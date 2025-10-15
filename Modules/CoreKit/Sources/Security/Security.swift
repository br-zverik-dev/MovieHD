//
//  Security.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Foundation
import LocalAuthentication
import SimpleKeychain

protocol SecurityProtocol: AnyObject {
    var savedUser: String? { get }
    var savedPassword: String? { get }
    var biometryType: BiometryType  { get }
    var biometricAuthAvailable: Bool { get }
    
    func save(userId id: String) throws
    func save(forPassword password: String) throws
    func isPasswordCorrect(_ password: String) -> Bool
    func removeIndentity() throws
    func biometricAuth(with prompt: String, completion: @escaping BiometryCompilationHandler)
}

class Security: NSObject {
    static var shared: SecurityProtocol = Security()
    
    private enum KeychainKey: String {
        case authPincode = "AuthPincode"
        case userId = "UserId"
    }
    
    private var biometryContext = LAContext()
    private override init() {}
    
    private var keychain: SimpleKeychain = {
        let keychain = SimpleKeychain()
        return keychain
    }()
    
    var biometricAuthAvailable: Bool {
        return biometryContext.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: nil)
    }
    
    var biometryType: BiometryType {
        guard biometryContext.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: nil) else { return .none }
        switch biometryContext.biometryType {
        case .faceID:
            return .faceID
        case .touchID:
            return .touchID
        default:
            return .none
        }
    }
    
    var savedUser: String? {
        return try? keychain.string(forKey: KeychainKey.userId.rawValue)
    }
    
    var savedPassword: String? {
        return try? keychain.string(forKey: KeychainKey.authPincode.rawValue)
    }
}

extension Security: SecurityProtocol {
    func save(userId id: String) throws {
       try keychain.set(id, forKey: KeychainKey.userId.rawValue)
    }
    
    func save(forPassword password: String) throws {
        try keychain.set(password, forKey: KeychainKey.authPincode.rawValue)
    }
    
    func isPasswordCorrect(_ password: String) -> Bool {
        guard let savedPassword, savedPassword.isEmpty, savedPassword != "" else { return false }
        return savedPassword == password
    }
    
    func removeIndentity() throws {
        try keychain.deleteAll()
    }

    func biometricAuth(
        with prompt: String,
        completion: @escaping BiometryCompilationHandler
    ) {
        biometryContext.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: prompt) { success, error in
            DispatchQueue.main.async {
                if let nsError = error as NSError? {
                    if nsError.code == kLAErrorUserFallback || nsError.code == kLAErrorAppCancel {
                        completion(false, nil)
                        return
                    }
                }
                completion(success, error)
            }
        }
    }
}
