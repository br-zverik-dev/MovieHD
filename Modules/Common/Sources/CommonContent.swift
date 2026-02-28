//
//  CommonContent.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Foundation

open class CommonContent {
    static let bundle = Bundle(for: CommonContent.self)

    public static let appName = NSLocalizedString(
        "Movie HD",
        bundle: bundle,
        comment: "Main -> MainView -> appNameTitle"
    )
    
    public static let search = NSLocalizedString(
        "Search...",
        bundle: bundle,
        comment: "Main -> MainView -> appNameTitle"
    )
    
    public static let appNameSubtitle = NSLocalizedString(
        "public api for movies",
        bundle: bundle,
        comment: "Main -> MainView -> appNameSubtitle"
    )
    
    public static let creatNumbersTitle = NSLocalizedString(
        "Придумайте 5-значный пин-код",
        bundle: bundle,
        comment: "Auth -> PinpadViewModel -> codeTitle"
    )
    public static let inputNumbersTitle = NSLocalizedString(
        "Ввидите 5-значной пин-код",
        bundle: bundle,
        comment: "Auth -> PinpadViewModel -> codeTitle"
    )
    
    public static let confirmNumbersTitle = NSLocalizedString(
        "Повторите 5-значный пин-код",
        bundle: bundle,
        comment: "Auth -> PinpadViewModel -> codeTitle"
    )
    
    public static let errorAuth = NSLocalizedString(
        "Ошибка аутентификации",
        bundle: bundle,
        comment: "Auth -> PinpadViewModel -> errorMessage"
    )
    
    public static let errorPincodeMessage = NSLocalizedString(
        "Пин-код не совпадает",
        bundle: bundle,
        comment: "Auth -> PinpadViewModel -> errorMessage"
    )
    
    public static let loadingMessage = NSLocalizedString(
        "Проверка...",
        bundle: bundle,
        comment: "Auth -> PinpadViewModel -> codeTitle"
    )
    
    public static let successMessage = NSLocalizedString(
        "Успешно!",
        bundle: bundle,
        comment: "Auth -> PinpadViewModel -> codeTitle"
    )
}

extension String {
    var localized: String {
        return NSLocalizedString(self, bundle: Bundle(for: CommonContent.self), comment: "")
    }
}
