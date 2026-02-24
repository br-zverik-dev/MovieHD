//
//  UserInfoView.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 08.04.2025.
//

import SwiftUI

struct UserInfoView: View {
    @Binding var selectedImage: UIImage?
    @Binding var isPhotoPickerPresented: Bool
    @Binding var isConfirmationPresented: Bool
    
    var body: some View {
        VStack(spacing: 8) {
            if let profileImage = selectedImage {
                Image(uiImage: profileImage)
                    .resizable()
                    .scaledToFill()
                    .clipShape(Circle())
                    .overlay(Circle().stroke(style: StrokeStyle(lineWidth: 4)))
                    .frame(width: 100, height: 100)
                    .onTapGesture {
                        isConfirmationPresented = true
                    }
                    .overlay(alignment: .bottomTrailing) {
                        ZStack {
                            Circle()
                                .foregroundStyle(.secondary)
                                .frame(width: 25, height: 25)
                            Image(systemName: "pencil")
                            
                        }
                        .offset(x: -5, y: -10)
                    }
            } else {
                Circle()
                    .fill(Color.gray.opacity(0.2))
                    .frame(width: 120, height: 120)
                    .overlay {
                        Text("Tap to Add")
                            .foregroundStyle(.secondary)
                            .font(.caption)
                    }
                    .onTapGesture {
                        isPhotoPickerPresented = true
                    }
            }
            VStack(spacing: 4) {
                Text("SUCODE")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text("user.name@exsample")
                    .foregroundStyle(.secondary)
                
                Button("Edite profile") {
                    ///Action
                }
                .font(.subheadline.bold())
                .foregroundStyle(.black)
                .padding(.vertical, 8)
                .padding(.horizontal, 20)
                .background(.white, in: Capsule())
                .padding(.top)
            }
            .padding(.top)
        }
    }
}
