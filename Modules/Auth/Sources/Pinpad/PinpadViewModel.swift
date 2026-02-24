//
//  PinpadViewModel.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Cerber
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
    
    private let cerber = Cerber.Security.shared
    private let кPrompt = "NSFaceIDUsageDescription"
    private var cancellables: Set<AnyCancellable> = []
    private let coordinator: AuthCoordinator
    
    init(worker: AutchApi, coordinator: AuthCoordinator) {
        self.worker = worker
        self.coordinator = coordinator
        secretCode = cerber.savedPassword ?? ""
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
        cerber.biometricAuth(with: кPrompt) { [weak self] success, error in
            guard success else { return }
            self?.featchAuth()
        }
    }
        
    func cleanIndentity() throws {
        try cerber.removeIndentity()
        secretCode.removeAll()
    }
    
    func pincodeAuthentication(pincode: String) {
        savePinPassword(pincode: pincode)
        cerber.biometricAuth(with: кPrompt) { [weak self] success, error in
            self?.featchAuth()
        }
    }
}

private extension PinpadViewModel {
    func featchAuth() {
        if let userId = cerber.savedUser, userId.isEmpty, userId != "" {
            try? cerber.save(userId: UUID().uuidString)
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
        guard !cerber.isPasswordCorrect(password) else { return }
        try? cerber.save(forPassword: password)
    }
}
