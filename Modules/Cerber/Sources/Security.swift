//
//  Security.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Foundation
import SimpleKeychain
import LocalAuthentication

public typealias BiometryCompilationHandler = (_ success: Bool, _ error: Error?) -> Void

public protocol SecurityProtocol: AnyObject {
    var savedUser: String? { get }
    var savedPassword: String? { get }
    var biometryType: BiometryType  { get }
    var biometricAuthAvailable: Bool { get }
    
    func save(userId id: String) throws
    func save(forPassword password: String) throws
    func isPasswordCorrect(_ password: String) -> Bool
    func removeIndentity() throws
    func biometricAuth(with prompt: String, completion: @escaping BiometryCompilationHandler)
    func biometricAuthAsync(with prompt: String) async throws -> Bool
}

public class Security: NSObject {
    public static var shared: SecurityProtocol = Security()
    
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
    
    public var biometricAuthAvailable: Bool {
        return biometryContext.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: nil)
    }
    
    public var biometryType: BiometryType {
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
    
    public var savedUser: String? {
        return try? keychain.string(forKey: KeychainKey.userId.rawValue)
    }
    
    public var savedPassword: String? {
        return try? keychain.string(forKey: KeychainKey.authPincode.rawValue)
    }
}

extension Security: SecurityProtocol {
    public func save(userId id: String) throws {
       try keychain.set(id, forKey: KeychainKey.userId.rawValue)
    }
    
    public func save(forPassword password: String) throws {
        try keychain.set(password, forKey: KeychainKey.authPincode.rawValue)
    }
    
    public func isPasswordCorrect(_ password: String) -> Bool {
        guard let savedPassword, savedPassword.isEmpty, savedPassword != "" else { return false }
        return savedPassword == password
    }
    
    public func removeIndentity() throws {
        try keychain.deleteAll()
    }

    public func biometricAuth(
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
    
    public func biometricAuthAsync(
        with prompt: String
    ) async throws -> Bool {
        return try await withCheckedThrowingContinuation { continuation in
            biometricAuth(with: prompt) { success, error in
                if let error = error {
                    continuation.resume(throwing: error)
                } else {
                    continuation.resume(returning: success)
                }
            }
        }
    }
}
