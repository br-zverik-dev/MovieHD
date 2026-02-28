//
//  PinPadAssembly.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 25.02.2026.
//

import Core
import SwiftUI

final class PinPadAssembly {
    @MainActor
    static func build(
        to routing: Routing?
    ) -> some View {
        let viewState = PinPadViewState()
        let api = PinPadApiWorker()
        let viewModel = PinPadViewModel(
            api: api,
            routing: routing,
            viewState: viewState
        )
        let reducer = PinPadReducer(viewModel: viewModel)

        return PinPadView(state: viewState, reducer: reducer)
    }
}
