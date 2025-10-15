//
//  SettingSections.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 08.04.2025.
//

import SwiftUI

struct SettingSections<Content>: View where Content: View {
    let title: String
    @ViewBuilder let content: Content
    
    init(
        _ title: String,
        @ViewBuilder content: @escaping () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8, content: {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(.secondary)
            
            VStack(spacing: 0) {
                content
            }
            .background(.gray.opacity(0.3))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        })
    }
}
