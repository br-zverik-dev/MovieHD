//
//  PinPadViewModel.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 25.02.2026.
//

import Core
import Cerber
import Combine
import Foundation

final actor PinPadViewModel: PinPadViewModelInput {
    private let cerber = Cerber.Security.shared
    private let api: PinPadApi
    private let routing: (any Routing)?
    private let viewState: PinPadViewStateOutput
    private var savedPin: String?
    private var currentTask: Task<Void, Never>?
    
    init(api: PinPadApi,
         routing: (any Routing)?,
         viewState: PinPadViewStateOutput) {
        self.api = api
        self.routing = routing
        self.viewState = viewState
        self.savedPin = nil
        
        Task { await self.initializeState() }
    }
    
    deinit {
        currentTask?.cancel()
    }
    
    fileprivate enum PinPadError: LocalizedError {
        case noSavedPin
        case invalidPin
        case pinsDoNotMatch
        case pinCreationFailed
        case authenticationFailed
        case biometryNotAvailable
    }

    func handleEvent(_ event: PinPadEvent) async {
        switch event {
        case .didAppear:
            await handleViewDidAppear()
        case let .pinInput(code: code):
            await handlePinInput(code)
        case .backspace:
            await handleBackspace()
        case .biometricAuth:
            await handleBiometricAuth()
        case .clearError:
            await clearError()
        case .retryAuth:
            await retryAuthentication()
        case .resetPin:
            await resetState()
        }
    }
}

// MARK: - Private Handlers
private extension PinPadViewModel {
    func handleViewDidAppear() async {
        let savedPin = savedPin
        await viewState.updateOnMainThread {
            $0.isBiometryEnabled = Security.shared.biometricAuthAvailable
            $0.biometricType = BiometryType.type
            
            if $0.isBiometryEnabled {
                $0.pinState.mode = .verification
            } else if savedPin == nil {
                $0.pinState.mode = .creation
            }
        }
    }
    
    func handlePinInput(
        _ code: String
    ) async {
        await viewState.updateOnMainThread {
            guard !$0.pageState.isLoading && $0.pinState.currentPin.count < 5 else {
                return
            }
            if $0.pageState.isError {
                $0.pageState = .idle
                $0.errorMessage = nil
            }
            
            $0.pinState.currentPin.append(code)
            
            if $0.pinState.isFull {
                Task { await self.processFullPin() }
            }
        }
    }
    
    func handleBackspace() async {
        await viewState.updateOnMainThread {
            guard !$0.pageState.isLoading &&
                  !$0.pinState.isEmpty else {
                return
            }
            $0.pinState.currentPin.removeLast()
            if $0.pageState.isError {
                $0.pageState = .idle
                $0.errorMessage = nil
            }
        }
    }
    
    func handleBiometricAuth() async {
        let isEnabled = await withCheckedContinuation { continuation in
            Task {
                await viewState.updateOnMainThread {
                    continuation.resume(returning: $0.isBiometryEnabled)
                }
            }
        }
        
        guard isEnabled else { return }
        
        do {
            try await authenticateWithBiometry()
        } catch {
            await handleError(error)
        }
    }
    
    func authenticateWithBiometry() async throws {
        await setLoading(true)
        defer { Task { await setLoading(false) } }
        
        if try await cerber.biometricAuthAsync(with: "NSFaceIDUsageDescription") {
            try await performAuthentication(userId: cerber.savedUser)
        }
    }
    
    func authenticateWithPin(_ pinCode: String) async throws {
        await setLoading(true)
        defer { Task { await setLoading(false) } }
        
        guard let savedPin = savedPin else {
            throw PinPadError.noSavedPin
        }
        
        guard pinCode == savedPin else {
            throw PinPadError.invalidPin
        }
        
        try await performAuthentication(userId: cerber.savedUser)
    }
    
    func createPin(
        _ pin: String
    ) async throws {
        await viewState.updateOnMainThread {
            $0.pinState.firstPin = pin
            $0.pinState.currentPin.removeAll()
            $0.pinState.mode = .confirmation
        }
    }
    
    func validatePinConfirmation(
        _ pinCode: String
    ) async throws {
        let firstPin = await withCheckedContinuation { continuation in
            Task {
                await viewState.updateOnMainThread {
                    continuation.resume(returning: $0.pinState.firstPin)
                }
            }
        }
        
        guard let firstPin = firstPin else {
            throw PinPadError.pinCreationFailed
        }
        
        guard pinCode == firstPin else {
            throw PinPadError.pinsDoNotMatch
        }
        
        try cerber.save(forPassword: pinCode)
        self.savedPin = pinCode

        try await performAuthentication(userId: cerber.savedUser)
    }
    
    func processFullPin() async {
        do {
            let mode = await withCheckedContinuation { continuation in
                Task {
                    await viewState.updateOnMainThread {
                        continuation.resume(returning: $0.pinState.mode)
                    }
                }
            }
            
            let currentPin = await withCheckedContinuation { continuation in
                Task {
                    await viewState.updateOnMainThread {
                        continuation.resume(returning: $0.pinState.currentPin)
                    }
                }
            }
            
            switch mode {
            case .verification:
                try await authenticateWithPin(currentPin)
                
            case .creation:
                try await createPin(currentPin)
                
            case .confirmation:
                try await validatePinConfirmation(currentPin)
            }
            
        } catch {
            await handleError(error)
        }
    }
    
    func performAuthentication(
        userId: String?
    ) async throws {
        let success = try await api.authenticate(userId: userId)
        
        if success {
            await handleSuccess()
        } else {
            throw PinPadError.authenticationFailed
        }
    }
    
    func handleSuccess() async {
        await viewState.updateOnMainThread {
            $0.pageState = .success
        }
        if cerber.savedUser == nil {
            try? cerber.save(userId: UUID().uuidString)
        }
        try? await Task.sleep(nanoseconds: 1_200_000_000)

        await routing?.handle(AuthAction.didLoading)
        try? await Task.sleep(nanoseconds: 500_000_000)
        await routing?.handle(AuthAction.showSignup)
    }
    
    func handleError(
        _ error: Error
    ) async {
        let message: String
        
        if let pinError = error as? PinPadError {
            message = pinError.localizedDescription
        } else {
            message = error.localizedDescription
        }
        
        await viewState.updateOnMainThread {
            $0.pageState = .error(message)
            $0.errorMessage = message
            $0.pinState.currentPin.removeAll()
            $0.shakeOffset = 10

            if case .verification = $0.pinState.mode {
                // Ничего не меняем для режима верификации
            } else if case .confirmation = $0.pinState.mode {
                $0.pinState.mode = .creation
                $0.pinState.firstPin = nil
            }
        }
        currentTask?.cancel()

        currentTask = Task { [weak self] in
            try? await Task.sleep(nanoseconds: 2_000_000_000)
            await self?.clearError()
        }
    }
    
    func retryAuthentication() async {
        await clearError()
        
        let mode = await withCheckedContinuation { continuation in
            Task {
                await viewState.updateOnMainThread {
                    continuation.resume(returning: $0.pinState.mode)
                }
            }
        }
        
        if mode == .confirmation {
            await viewState.updateOnMainThread {
                $0.pinState.mode = .creation
                $0.pinState.firstPin = nil
            }
        }
    }
    
    func initializeState() async {
        let savedPin = savedPin
        await viewState.updateOnMainThread {
            $0.isBiometryEnabled = Security.shared.biometricAuthAvailable
            $0.biometricType = BiometryType.type
            
            if savedPin != nil {
                $0.pinState.mode = .verification
            } else {
                $0.pinState.mode = .creation
            }
        }
    }
    
    func clearError() async {
        await viewState.updateOnMainThread {
            guard case .error = $0.pageState else { return }
            $0.pageState = .idle
            $0.errorMessage = nil
            $0.shakeOffset = 0
        }
    }
    
    func resetState() async {
        let savedPin = savedPin
        await viewState.updateOnMainThread {
            $0.pageState = .idle
            $0.pinState = PinCodeState()
            $0.errorMessage = nil
            $0.shakeOffset = 0
            
            if savedPin != nil {
                $0.pinState.mode = .verification
            } else {
                $0.pinState.mode = .creation
            }
        }
    }
    
    func setLoading(
        _ isLoading: Bool
    ) async {
        await viewState.updateOnMainThread {
            $0.pageState = isLoading ? .loading : .idle
        }
    }
}

// MARK: - Error Descriptions
fileprivate extension PinPadViewModel.PinPadError {
    var errorDescription: String? {
        switch self {
        case .noSavedPin:
            return "Пин-код не найден"
        case .invalidPin:
            return "Неверный пин-код"
        case .pinsDoNotMatch:
            return "Пин-коды не совпадают"
        case .pinCreationFailed:
            return "Ошибка создания пин-кода"
        case .authenticationFailed:
            return "Ошибка аутентификации"
        case .biometryNotAvailable:
            return "Биометрия недоступна"
        }
    }
}
