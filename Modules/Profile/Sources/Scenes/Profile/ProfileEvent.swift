//
//  ProfileEvent.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 08.04.2025.
//

import Foundation

enum ProfileEvent: ProfileAction {
    case openPinpadChange
    case didLogout
    case didChangePushNotification
    case didChangeFaceId
    case openStories
    case openSupport
    case didImageSaveProfile
}

extension ProfileEvent: Identifiable {
    var id: Int {
        return self.hashValue
    }
    public static func == (lhs: ProfileEvent, rhs: ProfileEvent) -> Bool {
        return lhs.id == rhs.id
    }
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
