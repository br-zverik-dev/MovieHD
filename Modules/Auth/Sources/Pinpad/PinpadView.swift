//
//  PinpadView.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 31.03.2025.
//

import Core
import Cerber
import Common
import SwiftUI

private enum Constants {
    static let appName: String = "Movie HD"
    static let pinSize: CGSize = .init(width: 8, height: 8)
    static let icon: CGSize = .init(width: 88, height: 88)
    static let spacing: CGFloat = 16
    static let padding: CGFloat = 16
    static let font = Font.custom("SBSansText-Regular", size: 16)
    static let deleteImage: String = "delete.left"
    static let highlightCodeColor: Color = .init(red: 254/255, green: 88/255, blue: 0/255)
    static let defaultCodeColor: Color = .init(red: 220/255, green: 220/255, blue: 220/255)
    static let errorCodeColor: Color = .init(red: 219/255, green: 0/255, blue: 0/255)
}

struct PinpadView<ViewModel: PinpadViewModelProtocol>: View {
    @ObservedObject var viewModel: ViewModel
    
    let numberPad = NumberPad()
    @State var statusTitle: String
    @State var shakeOffset: CGFloat = 0
    @State var pincode: String = ""
    @State var isFailureAuth: Bool = false
    
    init(viewModel: ViewModel) {
        self.viewModel = viewModel
        self.statusTitle = viewModel.secretCode.isEmpty
        ? Common.CommonContent.creatNumbersTitle
        : Common.CommonContent.inputNumbersTitle
    }
    
    var body: some View {
        VStack {
            Spacer()
            
            Text(statusTitle)
                .font(Constants.font)
                .tint(.secondary)
                .padding()

            HStack(spacing: 12) {
                ForEach(0..<5, id: \.self) { index in
                    Circle()
                        .frame(width: Constants.pinSize.width, height: Constants.pinSize.height)
                        .foregroundColor(foregroundPinColor(for: index))
                }
            }
            
            Text(Common.CommonContent.errorPincodeMessage)
                .font(Constants.font)
                .foregroundStyle(Color.red)
                .opacity(isFailureAuth ? 1 : 0)
                .padding()
            
            VStack(spacing: 0) {
                ForEach(numberPad.values, id: \.self) { rowIndex in
                    HStack(spacing: Constants.spacing) {
                        ForEach(rowIndex, id: \.self) { item in
                            Button {
                                Task { await handleButtonPressed(item: item) }
                            } label: {
                                switch item {
                                case RelatedButton.biometric.rawValue:
                                    BiometryType.type.image
                                        .font(.title3)
                                        .frame(width: Constants.icon.width, height: Constants.icon.height)
                                        .padding(Constants.padding)
                                    
                                case RelatedButton.backspace.rawValue:
                                    Image(systemName: Constants.deleteImage)
                                        .font(.title3)
                                        .frame(width: Constants.icon.width, height: Constants.icon.height)
                                        .padding(Constants.padding)
                                    
                                default:
                                    Text(item)
                                        .font(.largeTitle)
                                        .frame(width: Constants.icon.width, height: Constants.icon.height)
                                        .padding(Constants.padding)
                                }
                            }
                            .tint(.primary)
                        }
                    }
                }
            }
            .padding(.horizontal, Constants.padding)
            .offset(x: shakeOffset)
            .animation(.linear, value: shakeOffset)
            
            Spacer()
        }
    }
    
    func foregroundPinColor(for item: Int) -> Color {
        switch isFailureAuth {
        case true:
            return Constants.errorCodeColor
        case false:
            return (0..<pincode.count).contains(item)
            ? Constants.highlightCodeColor
            : Constants.defaultCodeColor
        }
    }
    
    func handleButtonPressed(item numberPadItem: String) async {
        switch numberPadItem {
        case RelatedButton.biometric.rawValue:
            viewModel.biometricAuthentication()
            
        case RelatedButton.backspace.rawValue:
            guard !pincode.isEmpty else { return }
            pincode.removeLast()
            
        default:
            guard pincode.count <= 5 else { return }
            pincode.append(numberPadItem)
            if isFailureAuth { isFailureAuth.toggle() }
            if viewModel.secretCode.isEmpty && pincode.count == 5 {
                viewModel.secretCode = pincode
                pincode.removeAll()
                statusTitle = Common.CommonContent.confirmNumbersTitle
            }
            
            if pincode.count == viewModel.secretCode.count {
                if pincode == viewModel.secretCode {
                    viewModel.pincodeAuthentication(pincode: pincode)
                } else {
                    try? await showAuthenticateError()
                }
            }
        }
    }
    
    private func showAuthenticateError() async throws {
        isFailureAuth = true
        shakeOffset = 7
        try await Task.sleep(nanoseconds: 10000)
        shakeOffset = -15
        try await Task.sleep(nanoseconds: 15000)
        shakeOffset = 0
        pincode.removeAll()
    }
}
