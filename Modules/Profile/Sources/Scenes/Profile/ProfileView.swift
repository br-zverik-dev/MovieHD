//
//  ProfileView.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 07.04.2025.
//

import SwiftUI
import PhotosUI

struct ProfileView: View {
    @State var pushNotificationEnabled: Bool = true
    @State var faceIDEnabled: Bool = false
    @State var selectedImage: UIImage?
    @State var profileImage: UIImage?
    @State var selectedPickerItem: PhotosPickerItem?
    @State var isEditorPresented: Bool = false
    @State var isPhotoPickerPresented: Bool = false
    @State var isConfirmationPresented: Bool = false
    @State var editorOffset: CGSize = .zero
    @State var editorScale: CGFloat = 1
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 34) {
                UserInfoView(
                    selectedImage: $selectedImage,
                    isPhotoPickerPresented: $isPhotoPickerPresented,
                    isConfirmationPresented: $isConfirmationPresented
                )
                Group {
                    SettingSections("Inventories") {
                        ProfileRow(icon: "building.2", title: "My stories", bageCount: 2)
                        ProfileRow(icon: "questionmark.circle", title: "Support")
                    }
                    
                    SettingSections("Preferences") {
                        ToggleView(title: "Push notifications", icon: "bell", isOn: $pushNotificationEnabled)
                        ToggleView(title: "Face ID", icon: "faceid", isOn: $faceIDEnabled)
                        NavigationLinkRow(icon: "key", title: "Pin Code")
                        NavigationLinkRow(icon: "arrowshape.turn.up.left", title: "Logout")
                    }
                }
            }
            .padding(.horizontal)
            .navigationBarTitleDisplayMode(.inline)
            .photosPicker(isPresented: $isPhotoPickerPresented, selection: $selectedPickerItem)
            .confirmationDialog("Avatar", isPresented: $isConfirmationPresented) {
                Button("Edite photo") {
                    isEditorPresented = true
                }
                Button("Choose new photo") {
                    editorScale = 1
                    editorOffset = .zero
                    selectedPickerItem = nil
                    isPhotoPickerPresented = true
                }
            } message: {
                Text("Edit Avatar")
            }
            .onChange(of: selectedPickerItem) { oldValue, newValue in
                Task {
                    guard let newImage = try? await newValue?.loadImage() else { return }
                    selectedImage = newImage
                }
            }
            .onChange(of: selectedImage) { oldValue, newValue in
                guard newValue != nil else { return }
                isEditorPresented = true
            }
            .fullScreenCover(isPresented: $isEditorPresented) {
                EditorView(profile: $profileImage, selectedImage: selectedImage, scale: $editorScale, offset: $editorOffset)
            }
        }
    }
}

#Preview  {
    ProfileView()
}
