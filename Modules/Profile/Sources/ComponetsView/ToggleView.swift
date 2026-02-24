//
//  ToggleView.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 08.04.2025.
//

import SwiftUI

struct ToggleView: View {
    let title: String
    let icon: String
    @Binding var isOn: Bool
    
    var body: some View {
        HStack {
            Image(systemName: icon)
            Text(title)
                .padding(.horizontal, 8)
            Spacer()
            Toggle("", isOn: $isOn)
                .labelsHidden()
            
        }
        .padding()
    }
}
