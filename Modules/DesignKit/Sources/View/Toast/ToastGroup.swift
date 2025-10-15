//
//  ToastGroup.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 07.04.2025.
//

import SwiftUI

struct ToastGroup<ViewModel: ToastViewModelProtocol>: View {
    @ObservedObject var viewModel: ViewModel
    
    var body: some View {
        GeometryReader { reader in
            ZStack {
                ForEach(viewModel.toasts) { toast in
                    ToastView(size: reader.size, toast: toast) {
                        viewModel.toasts.removeAll(where: { $0.id == toast.id })
                    }
                    .animation(.easeOut, body: { content in
                        content.offset(y: offset(toast))
                    })
                }
            }
            .padding(.bottom, reader.safeAreaInsets.top == .zero ? 15: 10)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
        }
    }
    
    func offset(_ toast: Toast) -> CGFloat {
        let index = CGFloat(viewModel.toasts.firstIndex(where: { $0.id == toast.id }) ?? 0)
        let toastsCount = CGFloat(viewModel.toasts.count) - 1
        return (toastsCount - index) >= 2 ? -20 : ((toastsCount - index) * -10 )
    }
}

