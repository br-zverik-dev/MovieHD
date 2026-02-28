//
//  PinPadApiWorker.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 25.02.2026.
//

import HTTP

struct PinPadApiWorker: PinPadApi {
    func authenticate(userId: String?) async throws -> Bool {
        // Имитация асинхронной операции
        try? await Task.sleep(nanoseconds: 2_000_000_000) // 2 секунды
        return true
    }
}
