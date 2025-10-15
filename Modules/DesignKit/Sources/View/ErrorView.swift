//
//  ErrorView.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 08.01.2025.
//

import SwiftUI

@frozen public enum PageStates: Hashable {
    case idle, loading, error, toast(message: String)
}

@frozen public struct ErrorView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding private var state: PageStates
    private var model: ErrorModel
    private var buttonAction: (() -> Void)?

    public init(
        model: ErrorModel = .Builder().make(),
        state: Binding<PageStates>,
        buttonAction: (() -> Void)? = nil
    ) {
        self.model = model
        self.buttonAction = buttonAction
        self._state = state
    }

    public var body: some View {
        VStack {
            closeButtonView
            Spacer()

            VStack {
                iconImageView
                    .imageScale(.large)
                    .font(.largeTitle)

                Text(model.title)
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
            }
            .padding(.bottom)

            subTitleView

            Spacer()

        }.padding(.vertical)
    }
}

// MARK: - UIComponents
private extension ErrorView {
    @ViewBuilder
    var iconImageView: some View {
        if let icon = model.icon {
            Image(icon)
        } else if let systemName = model.systemName {
            Image(systemName: systemName)
        }
    }

    @ViewBuilder
    var subTitleView: some View {
        if let subtitle = model.subtitle {
            Text(subtitle)
                .foregroundStyle(.secondary)
                .font(.headline)
                .multilineTextAlignment(.center)
        }
    }

    @ViewBuilder
    var buttonView: some View {
        if let buttonTitle = model.buttonTitle {
            Button {
                buttonAction?()
                state = .loading
                dismiss()
            } label: {
                Spacer()
                Text(buttonTitle)
                    .bold()
                    .padding(.vertical, 5)
                Spacer()
            }
            .buttonStyle(.borderedProminent)
            .padding(.horizontal)
        }
    }
    
    @ViewBuilder
    var closeButtonView: some View {
        HStack {
            Spacer()
            Button {
                buttonAction?()
                state = .loading
                dismiss()
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .font(.title)
            }
            .accentColor(.secondary)
        }
        .padding(.horizontal)
    }
}

// MARK: - Model
public struct ErrorModel {
    var title: LocalizedStringKey
    var subtitle: LocalizedStringKey?
    var icon: String?
    var systemName: String?
    var buttonTitle: LocalizedStringKey?

    public class Builder {
        private var title: LocalizedStringKey = "Error!"
        private var subtitle: LocalizedStringKey? = "We encountered an error.\n Please try again later!"
        private var icon: String?
        private var systemName: String? = "externaldrive.fill.trianglebadge.exclamationmark"
        private var buttonTitle: LocalizedStringKey? = "Try Again!"

        public init() {}

        @discardableResult
        public func title(_ title: LocalizedStringKey) -> Self {
            self.title = title
            return self
        }

        @discardableResult
        public func subtitle(_ subtitle: LocalizedStringKey?) -> Self {
            self.subtitle = subtitle
            return self
        }

        @discardableResult
        public func icon(_ icon: String?) -> Self {
            self.icon = icon
            return self
        }

        @discardableResult
        public func systemName(_ systemName: String?) -> Self {
            self.systemName = systemName
            return self
        }

        @discardableResult
        public func buttonTitle(_ buttonTitle: LocalizedStringKey?) -> Self {
            self.buttonTitle = buttonTitle
            return self
        }

        public func make() -> ErrorModel {
            return .init(
                title: title,
                subtitle: subtitle,
                icon: icon,
                systemName: systemName,
                buttonTitle: buttonTitle
            )
        }
    }
}
