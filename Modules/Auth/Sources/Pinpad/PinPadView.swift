//
//  PinPadView.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 26.02.2026.
//

import Core
import Cerber
import Common
import SwiftUI

struct PinPadView: View {
    @StateObject private var state: PinPadViewState
    private let reducer: PinPadReducer
    
    private let numberPad = NumberPad()
    @State private var statusTitle: String
    @State private var shakeOffset: CGFloat = 0
    @State private var pincode: String = ""
    @State private var isFailureAuth: Bool = false
    @State private var isSuccessAuth: Bool = false
    @State private var successScale: CGFloat = 1.0
    @State private var successOffset: CGFloat = 0
    
    init(state: PinPadViewState, reducer: PinPadReducer) {
        self._state = StateObject(wrappedValue: state)
        self.reducer = reducer
        self.statusTitle = state.pinState.mode.title
    }
    
    var body: some View {
        VStack {
            Spacer()
            
            Text(statusTitle)
                .font(PinPadConstants.font)
                .tint(.secondary)
                .padding()
            
            HStack(spacing: PinPadConstants.padding) {
                ForEach(0..<5, id: \.self) { index in
                    indicatorView
                        .foregroundColor(color(for: index))
                        .scaleEffect(successScale)
                        .offset(x: successOffset(for: index))
                }
            }
            
            Text(CommonContent.errorPincodeMessage)
                .font(PinPadConstants.font)
                .foregroundStyle(Color.red)
                .opacity(isFailureAuth ? 1 : 0)
                .padding()
            
            NumberPadView(
                numberPad: numberPad,
                action: handleButtonPressed(_:)
            )
            .offset(x: shakeOffset)
            .animation(.linear, value: shakeOffset)
            .opacity(isSuccessAuth ? 0.5 : 1)
            .disabled(isSuccessAuth)
            
            Spacer()
        }
        .onAppear {
            reducer.send(.didAppear)
        }
        .onChange(of: state.pinState.mode) { oldValue, newValue in
            statusTitle = newValue.title
        }
        .onChange(of: state.pageState) { oldValue, newValue in
            if case .error = newValue {
                Task { await showAuthenticateError() }
            } else if case .success = newValue {
                Task { await showSuccessAnimation() }
            }
        }
        .onChange(of: state.pinState.currentPin) { oldValue, newValue in
            if isFailureAuth && !newValue.isEmpty {
                isFailureAuth = false
            }
        }
    }
}

private extension PinPadView {
    @ViewBuilder
    var indicatorView: some View {
        Circle()
            .frame(width: PinPadConstants.pinSize.width, height: PinPadConstants.pinSize.height)
            .animation(
                isSuccessAuth
                ? .spring(response: 0.6, dampingFraction: 0.7, blendDuration: 0.3)
                : .default,
                value: successScale
            )
            .animation(
                isSuccessAuth
                ? .easeInOut(duration: 0.5)
                : .default,
                value: successOffset
            )
    }
    
    func handleButtonPressed(
        _ code: String
    ) async {
        guard !isSuccessAuth else { return }
        switch code {
        case RelatedButton.biometric.rawValue:
            reducer.send(.biometricAuth)
            
        case RelatedButton.backspace.rawValue:
            guard !state.pinState.currentPin.isEmpty else { return }
            reducer.send(.backspace)
            
        default:
            guard state.pinState.currentPin.count < 5 else { return }
            reducer.send(.pinInput(code: code))
        }
    }
    
    func color(
        for index: Int
    ) -> Color {
        if isFailureAuth {
            return PinPadConstants.errorCodeColor
        }
        
        let isFilled = (0..<state.pinState.currentPin.count).contains(index)
        
        if isSuccessAuth && isFilled {
            return PinPadConstants.highlightCodeColor.opacity(isSuccessAuth ? 0.8 : 1)
        }
        
        return isFilled
        ? PinPadConstants.highlightCodeColor
        : PinPadConstants.defaultCodeColor
    }
    
    func showAuthenticateError() async {
         isFailureAuth = true
         shakeOffset = 7
         try? await Task.sleep(nanoseconds: 100_000_000)
         shakeOffset = -15
         try? await Task.sleep(nanoseconds: 150_000_000)
         shakeOffset = 0
     }
    
    func successOffset(for index: Int) -> CGFloat {
        guard isSuccessAuth else { return 0 }
        
        let isFilled = (0..<state.pinState.currentPin.count).contains(index)
        guard isFilled else { return 0 }
        
        let centerIndex = 2
        let distanceFromCenter = CGFloat(index - centerIndex)

        return successOffset * distanceFromCenter * 3
    }

    func showSuccessAnimation() async {
        isSuccessAuth = true

        withAnimation(.easeInOut(duration: 0.3)) {
            successScale = 1.4
        }
        
        try? await Task.sleep(nanoseconds: 300_000_000)

        withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
            successScale = 0.8
            successOffset = 5
        }
        
        try? await Task.sleep(nanoseconds: 400_000_000)

        withAnimation(.easeInOut(duration: 0.4)) {
            successScale = 1.2
            successOffset = 8
        }
        
        try? await Task.sleep(nanoseconds: 350_000_000)
        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
            successScale = 1.0
            successOffset = 0
        }
        try? await Task.sleep(nanoseconds: 400_000_000)
        isSuccessAuth = false
    }
}
