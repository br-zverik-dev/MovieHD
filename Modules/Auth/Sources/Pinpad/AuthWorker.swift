//
//  AuthWorker.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Combine
import Foundation

protocol AutchApi {
    func loadAuth(userId id: String?) -> AnyPublisher<Bool, Never>
}

struct AutchWorker: AutchApi {
    func loadAuth(userId id: String?) -> AnyPublisher<Bool, Never> {
        //Временная заглушка
        return Timer.publish(every: 5, on: .main, in: .common)
            .autoconnect()
            .first()
            .map { _ in true }
            .eraseToAnyPublisher()
    }
}
