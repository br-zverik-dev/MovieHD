//
//  ProfileContract.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 08.04.2025.
//

import SwiftUI
import PhotosUI
import Foundation

protocol ProfileService {
    func loadImage() async throws -> UIImage
}

protocol ProfileViewModelInput: Actor {
    associatedtype Event: ProfileAction
    func handleEvent(_ action: Event) async
}

protocol ProfileViewModelOutput: Actor {
    func openEditor() async throws
    func openPhotoPicker() async throws
    func openConfirmation() async throws
    
}

protocol ProfileViewStateInput: ObservableObject {
    var isEditorPresented: Bool { get set }
    var isPhotoPickerPresented: Bool { get set }
    var isConfirmationPresented: Bool { get set }
    var editorOffset: CGSize { get set }
    var editorScale: CGFloat { get set }
    var pushNotificationEnabled: Bool { get set }
    var faceIDEnabled: Bool { get set }
    
    var selectedImage: UIImage? { get set }
    var profileImage: UIImage { get set }
    var selectedPickerItem: PhotosPickerItem? { get set }
}

protocol ProfileReduceInput: Sendable {
    associatedtype ViewModel: ProfileViewModelInput where ViewModel.Event == ProfileEvent
    func send(_ action: ViewModel.Event)
    func asyncSend(_ action: ViewModel.Event) async
}

protocol ProfileViewStateOutput: AnyObject {
    func updateOnMainThread<T: ProfileViewStateInput>(_ handler: @MainActor @Sendable (T) -> Void) async
}

protocol ProfileAction: Hashable {}
