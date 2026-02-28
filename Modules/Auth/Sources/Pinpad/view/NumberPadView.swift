//
//  NumberPadView.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 27.02.2026.
//

import SwiftUI

struct NumberPadView: View {
    let numberPad: NumberPad
    let action: (String) async -> Void
    var body: some View {
        ForEach(numberPad.values, id: \.self) { row in
            NumberPadGridRow(row: row) { item in
                NumberButtonView(item: item, action: action)
            }
        }
        .padding(.horizontal, PinPadConstants.padding)
    }
}
