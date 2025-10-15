//
//  Errorlable.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 08.01.2025.
//

import SwiftUI

public extension View {
    @ViewBuilder
    func errorView<LoadingContent: View>(
        pageState: Binding<PageStates>,
        action: @escaping () -> Void,
        @ViewBuilder loadingContent: () -> LoadingContent = { Loader() }
    ) -> some View {
        self.modifier(ErrorViewModifier(pageState: pageState) {
            ErrorView(state: pageState) {
                action()
            }
        } loadingContent: {
            loadingContent()
        })
    }

    @ViewBuilder
    func errorableView<Content: View, LoadingContent: View>(
        pageState: Binding<PageStates>,
        @ViewBuilder content: () -> Content,
        @ViewBuilder loadingContent: (() -> LoadingContent) = { Loader() }
    ) -> some View {
        self.modifier(ErrorViewModifier(pageState: pageState) {
            content()
        } loadingContent: {
            loadingContent()
        })
    }
}

public struct ErrorViewModifier<
    ErrorContent: View,
    LoadingContent: View
>: ViewModifier {
    @State private var sheetTrigger: Bool = false
    @State private var overlayWindow: UIWindow?
    @Binding var pageState: PageStates
    var errorContent: ErrorContent
    var loadingContent: LoadingContent
    @StateObject private var toastModel: ToastViewModel

    public init(
        pageState: Binding<PageStates>,
        @ViewBuilder errorContent: () -> ErrorContent,
        @ViewBuilder loadingContent: () -> LoadingContent
    ) {
        self._pageState = pageState
        self.errorContent = errorContent()
        self.loadingContent = loadingContent()
        _toastModel = .init(wrappedValue: .init())
    }

    public func body(content: Content) -> some View {
        Group {
            if case .idle = pageState {
                content
            }
            if case .loading = pageState {
                ZStack {
                    content
                    loadingContent
                }
            }
            if case let .toast(message) = pageState {
                content
                    .onAppear {
                        toastModel.present(title: message, symbol: nil)
                        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene, overlayWindow == nil {
                            let window = PassthrougWindow(windowScene: windowScene)
                            window.backgroundColor = .clear
                            let rootView = ToastGroup(viewModel: toastModel)
                            let rootViewConroller = UIHostingController(rootView: rootView)
                            rootViewConroller.view.frame = windowScene.keyWindow?.frame ?? .zero
                            rootViewConroller.view.backgroundColor = .clear
                            window.rootViewController = rootViewConroller
                            window.isHidden = false
                            window.isUserInteractionEnabled = true
                            window.tag = 1009
                            overlayWindow = window
                        }
                    }
            }
        }
        .onChange(of: pageState) {
            sheetTrigger = ($0 == .error)
        }
        .fullScreenCover(isPresented: $sheetTrigger) {
            errorContent
        }
    }
}

fileprivate class PassthrougWindow: UIWindow {
    override func hitTest(_ point: CGPoint, with event: UIEvent?) -> UIView? {
        guard let view = super.hitTest(point, with: event) else { return nil }
        return rootViewController?.view == view ? nil : view
    }
}
