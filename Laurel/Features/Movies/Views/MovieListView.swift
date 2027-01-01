//
//  MovieListView.swift
//  Laurel
//
//  Created by 张鸿燊 on 7/3/2024.
//

import SwiftUI

struct MovieListView: View {
    
    @State var movies: [Movie] = []
    @State var sortable = true
    @State private var orderProperty: MovieOrderProperty = .title
    @State private var order: SortOrder = .forward
    @State private var searchText: String = ""
    @State private var columns: [GridItem] = []

    private var filteredMovies: [Movie] {
        var filtered: [Movie] = movies
        if !searchText.isEmpty {
            let search = searchText.lowercased()
            filtered = movies.filter {
                $0.metadata.title.lowercased().contains(search)
            }
        }
        guard sortable else { return filtered }
        return switch orderProperty {
        case .title: filtered.sorted(by: \.metadata.title, order: order)
        case .releaseDate: filtered.sorted(by: \.metadata.releaseDate, order: order)
        case .createdAt: filtered.sorted(by: \.metrics.createdAt, order: order)
        case .watchedAt: filtered.sorted(by: \.metrics.watchedAt, order: order)
        case .popularity: filtered.sorted(by: \.metadata.popularity, order: order)
        }
    }
    
    var body: some View {
        MainView()
            .frame(minWidth: Portrait.width())
            .safeAreaPadding()
            .focusEffect()
            .toolbar{ ToolbarItems() }
            .searchable(text: $searchText)
    }
}

extension MovieListView {
    
    @ViewBuilder
    func MainView() -> some View {
        GeometryReader { proxy in
            ScrollView {
                LazyVGrid(columns: columns, alignment: .leading) {
                    ForEach(filteredMovies) { movie in
                        NavigationLink {
                            MovieDetailView(movie: movie)
                                .navigationTitle(movie.metadata.title)
                        } label: {
                            MovieCard(movie: movie, width: Portrait.width())
                        }
                        .buttonStyle(.borderless)
                    }
                }
            }
            .scrollIndicators(.never, axes: .vertical)
            .onChange(of: proxy.size.width, initial: true) { _, newValue in
                columns = Array(repeating: .init(.fixed(Portrait.width()), alignment: .top),
                                count: Int(newValue / Portrait.width()))
            }
        }
    }
}

// MARK: Toolbar

extension MovieListView {
    
    @ToolbarContentBuilder
    func ToolbarItems() -> some ToolbarContent {
        ToolbarItemGroup {
            Menu("Action", systemImage: "ellipsis.circle") {
                if sortable {
                    Menu("Sort By") {
                        Group {
                            Picker("", selection: $orderProperty) {
                                ForEach(MovieOrderProperty.allCases) { order in
                                    Text(order.localizedKey).tag(order)
                                }
                            }

                            Picker("", selection: $order) {
                                Text("Ascending").tag(SortOrder.forward)
                                Text("Descending").tag(SortOrder.reverse)
                            }
                            
                        }
                        .pickerStyle(.inline)
                        .labelsHidden()
                    }
                }
            }
        }
    }
}

#Preview {
    MovieListView()
}
