//
//  NumberButtonView.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 26.02.2026.
//

import Cerber
import SwiftUI

struct NumberButtonView: View {
    let item: String
    let action: (String) async -> Void
    private let buttonStyle = ScaleButtonStyle()
    
    var body: some View {
        Button {
            Task { await action(item) }
        } label: {
           title(named: item)
        }
        .buttonStyle(buttonStyle)
        .tint(.primary)
    }
    
    @ViewBuilder
    private func title(named: String) -> some View {
        switch item {
        case RelatedButton.biometric.rawValue:
            BiometryType.type.image
                .font(.title3)
                .frame(width: PinPadConstants.buttonSize.width, height: PinPadConstants.buttonSize.height)
                .padding(PinPadConstants.padding)
            
        case RelatedButton.backspace.rawValue:
            Image(systemName: PinPadConstants.deleteImage)
                .font(.title3)
                .frame(width: PinPadConstants.buttonSize.width, height: PinPadConstants.buttonSize.height)
                .padding(PinPadConstants.padding)
            
        default:
            Text(item)
                .font(.largeTitle)
                .frame(width: PinPadConstants.buttonSize.width, height: PinPadConstants.buttonSize.height)
                .padding(PinPadConstants.padding)
        }
    }
}
