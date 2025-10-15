//
//  EditorView.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 07.04.2025.
//

import SwiftUI

struct EditorView: View {
    let selectedImage: UIImage?
    @Binding var scale: CGFloat
    @State var lastScale: CGFloat = 1.0
    @Binding var offset: CGSize
    @State var lastOffset: CGSize = .zero
    @State var showImagePicker: Bool = false
    
    @Binding var profileImage: UIImage?
    @Environment(\.dismiss) var dismiss
    
    let cirleDiameter: CGFloat = 300
    
    init(
        profile image: Binding<UIImage?>,
        selectedImage: UIImage?,
        scale: Binding<CGFloat>,
        offset: Binding<CGSize>
    ) {
        self.selectedImage = selectedImage
        _profileImage = image
        _scale = scale
        _offset = offset
    }
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .overlay {
                    Circle()
                        .frame(width: cirleDiameter, height: cirleDiameter)
                        .blendMode(.destinationOut)
                }
                .compositingGroup()
                .background {
                    if let selectedImage = selectedImage {
                        Image(uiImage: selectedImage)
                            .resizable()
                            .scaledToFill()
                            .scaleEffect(scale)
                            .offset(offset)
                    }
                }
                .clipped()
            HStack {
                Button(action: { dismiss() }) {
                    Text("Cancel")
                        .bold()
                        .foregroundStyle(.white)
                }
                Spacer()
                
                Button(action: saveProfileImage) {
                    Text("Continue")
                        .foregroundStyle(.black)
                        .frame(width: 120, height: 56)
                        .background(.white, in: .capsule)
                }
            }
            .padding()
            .padding(.bottom, 24)
            .frame(maxHeight: .infinity, alignment: .bottom)
            
        }
        .ignoresSafeArea()
        .gesture(
            SimultaneousGesture(
                DragGesture()
                    .onChanged { value in
                        let newOffset = CGSize(
                            width: lastOffset.width + value.translation.width,
                            height: lastOffset.height + value.translation.height
                        )
                        offset = clampedOffsetWithinScreen(for: newOffset)
                    }
                    .onEnded { _ in
                        lastOffset = offset
                    },
                MagnificationGesture()
                    .onChanged { value in
                        scale = lastScale * value
                    }
                    .onEnded { _ in
                        lastScale = scale
                        offset = clampedOffsetWithinScreen(for: offset)
                        lastOffset = offset
                    }
            )
        )
        .onAppear {
            scale = 1
            lastScale = 1
            offset = .zero
            lastOffset = .zero
        }
    }
}

//MARK: - Action
private extension EditorView {
    func clampedOffsetWithinScreen(for proposedOffest: CGSize) -> CGSize {
        let width = UIScreen.main.bounds.width
        let height = UIScreen.main.bounds.height
        
        let maxX = width / 2
        let maxY = height / 2
        
        return CGSize(
            width: min(max(proposedOffest.width, -maxX), maxX),
            height: min(max(proposedOffest.height, -maxY), maxY)
        )
    }
    func saveProfileImage() {
        guard
            selectedImage != nil,
            let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
            let window = windowScene.windows.first else {
            return
        }
        
        let cropRect = CGRect(
            x: (UIScreen.main.bounds.width - cirleDiameter) / 2,
            y: (UIScreen.main.bounds.height - cirleDiameter) / 2,
            width: cirleDiameter,
            height: cirleDiameter
        )
        
        let renderer = UIGraphicsImageRenderer(bounds: cropRect)
        profileImage = renderer.image(actions: { _ in
            window.drawHierarchy(in: window.bounds, afterScreenUpdates: true)
        })
        dismiss()
    }
}

#Preview {
    Text("Test")
        .fullScreenCover(isPresented: .constant(true)) {
            EditorView(
                profile: .constant(nil),
                selectedImage: UIImage(named: "Agent"),
                scale: .constant(1),
                offset: .constant(.zero)
            )
        }
}
