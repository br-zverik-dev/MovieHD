//
//  PinPadPageState.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 25.02.2026.
//

import Common

enum PinPadMode: Equatable {
    case creation, confirmation, verification
    
    var title: String {
        switch self {
        case .creation:
            return CommonContent.creatNumbersTitle
        case .confirmation:
            return CommonContent.confirmNumbersTitle
        case .verification:
            return CommonContent.inputNumbersTitle
        }
    }
}

enum PinPadPageState: Equatable {
    case idle, loading, success, error(String)
    
    var isError: Bool {
        if case .error = self { return true }
        return false
    }
    
    var isLoading: Bool {
        if case .loading = self { return true }
        return false
    }
    
    var isSuccess: Bool {
        if case .success = self { return true }
        return false
    }
}
