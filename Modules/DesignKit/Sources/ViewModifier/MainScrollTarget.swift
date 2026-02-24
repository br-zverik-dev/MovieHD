//
//  MainScrollTarget.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 21.01.2025.
//

import SwiftUI

struct MainScrollTarget: ScrollTargetBehavior {
    let searchHeight: CGFloat = 40
    let topInset: CGFloat = 75
    
    func updateTarget(_ target: inout ScrollTarget, context: TargetContext) {
        let endPoint = target.rect.minY
        
        if endPoint < topInset {
            if endPoint > searchHeight {
                target.rect.origin = .init(x: 0, y: topInset)
            } else {
                target.rect.origin = .zero
            }
        }
    }
}
