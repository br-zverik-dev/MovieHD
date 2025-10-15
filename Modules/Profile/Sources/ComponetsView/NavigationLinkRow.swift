//
//  NavigationLinkRow.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 08.04.2025.
//

import SwiftUI

struct NavigationLinkRow: View {
    let icon: String
    let title: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .frame(width: 24, height: 24)
            Text(title)
                .padding(.horizontal, 8)
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.secondary)
            
        }
        .padding()
    }
}
