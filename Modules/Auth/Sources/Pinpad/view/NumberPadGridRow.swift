//
//  NumberPadRow.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 27.02.2026.
//

import SwiftUI

struct NumberPadGridRow<Content: View>: View {
    let row: [String]
    let content: (String) -> Content
    
    init(row: [String],
         @ViewBuilder content: @escaping (String) -> Content) {
        self.row = row
        self.content = content
    }
    
    var body: some View {
        HStack(spacing: 12) {
            ForEach(row, id: \.self) { item in
                content(item)
            }
        }
    }
}
