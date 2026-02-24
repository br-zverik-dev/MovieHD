//
//  MainView.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 26.03.2025.
//

import Core
import SwiftUI
import DesignKit

fileprivate enum Constants {
    static let headerHeight: CGFloat = 60
    static let spacing: CGFloat = 15
    static let avatarSize: CGFloat = 40
}

struct MainView<
    ViewState: MainViewStateInput,
    Reducer: MainViewReduceInput
>: View where ViewState: ObservableObject, Reducer: Sendable {
    let reducer: Reducer
    @ObservedObject var viewState: ViewState
    @State var isSearchingActive: Bool = false
    @State var scrollOffset: CGFloat = 0
    @State var scrollTopInset: CGFloat = 0
    @State var startTopInset: CGFloat = 0
    
    var body: some View {
        NavigationStack {
            ScrollView(.vertical) {
                LazyVStack(spacing: 26) {
                    TabBar(activeTab: $viewState.searchModule)
                        .frame(height: isSearchingActive ? 0 : nil, alignment: .top)
                        .opacity(isSearchingActive ? 0 : 1)
                        .offset(y: (scrollOffset + startTopInset) > 0 ? (scrollTopInset + scrollOffset): 0)
                        .padding(.bottom, 10)
                        .zIndex(1000)
                        .background {
                            let progress = min(max((scrollOffset + startTopInset - 110) / 15 , 0), 1)
                            ZStack(alignment: .bottom) {
                                Rectangle()
                                    .fill(Color.secondary.opacity(0.1))
                                
                                Rectangle()
                                    .fill(.gray.opacity(0.3))
                                    .frame(height: 1)
                            }
                            .padding(.top, -scrollTopInset)
                            .opacity(progress)
                        }
                   
                    switch viewState.widgetType {
                    case .main:
                        MainWidgets(reducer: reducer, widgets: viewState.widgets)
                            .padding(.vertical, 15)
                    case .grid(let module):
                        if let widget = viewState.widgets.first(where: { $0.module == module }) {
                            GridViewer {
                                AsyncContent(
                                    reducer: reducer,
                                    movies: widget.response.results,
                                    currentPage: widget.response.page) { nextPage in
                                        await reducer.asyncSend(.preFeatchData(widget: widget, page: nextPage))
                                    }
                            }
                            .padding(15)
                        }
                    case .searchlable:
                        SearchWidget(
                            reducer: reducer,
                            response: viewState.searchResponse,
                            module: $viewState.searchModule,
                            searchText: $viewState.searchText
                        )
                    }
                }
            }
            .errorView(pageState: $viewState.pageState, action: {
                reducer.send(.viewDidAppear)
            })
            .scrollIndicators(.hidden)
            .onScrollGeometryChange(for: CGFloat.self) {
                $0.contentOffset.y
            } action: { oldValue, newValue in
                scrollOffset = newValue
            }
            .onScrollGeometryChange(for: CGFloat.self) {
                $0.contentInsets.top
            } action: { oldValue, newValue in
                if startTopInset == .zero {
                    startTopInset = newValue
                }
                scrollTopInset = newValue
            }
            .background(Color.secondary.opacity(0.01))
            .navigationTitle("Movie HD")
            .animation(.easeInOut(duration: 0.2), value: isSearchingActive)
            .searchable(
                text: $viewState.searchText,
                isPresented: $isSearchingActive,
                placement: .navigationBarDrawer(displayMode: .automatic)
            )
            .onSubmit(of: .search) {
                reducer.send(.userDidSearch)
            }
            .toolbarBackgroundVisibility(.hidden, for: .navigationBar)
            .onChange(of: viewState.searchText, { oldValue, newValue in
                reducer.send(.search(text: newValue, module: viewState.searchModule))
            })
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    BackButton(widgetType: $viewState.widgetType)
                        .frame(width: Constants.avatarSize)
                        .frame(height: Constants.avatarSize)
                        .padding(.horizontal, 10)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        reducer.send(.openProfile)
                    } label: {
                        Image(Icon.avatar)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: Constants.avatarSize, height: Constants.avatarSize)
                            .clipShape(.circle)
                    }
                }
            }
        }
        .task {
            await reducer.asyncSend(.viewDidAppear)
        }
    }
}

#Preview {
    @Previewable var language: ListRoute.Language = .en
    @Previewable var widget: WidgetType = .main
    MainAssembly.makeView(language: language, widget: widget)
}
