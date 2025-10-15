//
//  ProfileRow.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 08.04.2025.
//

import SwiftUI

struct ProfileRow: View {
    let icon: String
    let title: String
    var bageCount: Int?

    var body: some View {
        HStack {
            Image(systemName: icon)
                .frame(width: 24, height: 24)
            Text(title)
            Spacer()
            if let bageCount = bageCount {
                Text("\(bageCount)")
                    .font(.caption)
                    .padding(10)
                    .background(Circle().fill(Color.gray.opacity(0.2)))
            }
            Image(systemName: "chevron.right")
                .foregroundColor(.secondary)
        }
        .padding()
    }
}
