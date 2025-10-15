//
//  PinpadViewModel.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Combine
import Foundation
import LocalAuthentication

@MainActor
protocol PinpadViewModelProtocol: ObservableObject {
    var secretCode: String { get set }
    var isBiometryEnabled: Bool { get }
    func biometricAuthentication()
    func pincodeAuthentication(pincode password: String)
    func cleanIndentity() throws
}

final class PinpadViewModel: PinpadViewModelProtocol {
    @Published var secretCode: String = ""
    let worker: AutchApi
    var isBiometryEnabled: Bool

    private let кPrompt = "NSFaceIDUsageDescription"
    private var cancellables: Set<AnyCancellable> = []
    private let coordinator: AuthCoordinator
    
    init(worker: AutchApi, coordinator: AuthCoordinator) {
        self.worker = worker
        self.coordinator = coordinator
        secretCode = Security.shared.savedPassword ?? ""
        isBiometryEnabled = Security.shared.biometricAuthAvailable
        biometricAuthentication()
    }
    
    deinit {
        cancellables.forEach {
            $0.cancel()
        }
    }
    
    func biometricAuthentication() {
        guard isBiometryEnabled else { return }
        Security.shared.biometricAuth(with: кPrompt) { [weak self] success, error in
            guard success else { return }
            self?.featchAuth()
        }
    }
        
    func cleanIndentity() throws {
        try Security.shared.removeIndentity()
        secretCode.removeAll()
    }
    
    func pincodeAuthentication(pincode: String) {
        savePinPassword(pincode: pincode)
        Security.shared.biometricAuth(with: кPrompt) { [weak self] success, error in
            self?.featchAuth()
        }
    }
}

private extension PinpadViewModel {
    func featchAuth() {
        if let userId = Security.shared.savedUser, userId.isEmpty, userId != "" {
           try? Security.shared.save(userId: UUID().uuidString)
        }
        worker.loadAuth(userId: Security.shared.savedUser)
            .handleEvents(receiveSubscription: { [weak self] _ in
                guard let self else { return }
                self.coordinator.handle(AuthAction.didLoading)
            })
            .receive(on: DispatchQueue.main)
            .sink { [weak self] succses in
                guard let self else { return }
                self.coordinator.handle(AuthAction.showSignup)
            }
            .store(in: &cancellables)
    }
    
    func savePinPassword(pincode password: String) {
        guard !Security.shared.isPasswordCorrect(password) else { return }
        try? Security.shared.save(forPassword: password)
    }
}
