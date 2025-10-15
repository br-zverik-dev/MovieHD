//
//  MovieContent.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Foundation

class MovieContent {
    static let bundle = Bundle(for: MovieContent.self)
    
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
    
    enum Icon {
         static let search: String = "magnifyingglass"
         static let chevron: String = "chevron.left"
         static let mic: String = "microphone.fill"
         static let avatar: String = "pic"
     }
}

extension String {
    var localized: String {
        return NSLocalizedString(self, bundle: Bundle(for: MovieContent.self), comment: "")
    }
}
