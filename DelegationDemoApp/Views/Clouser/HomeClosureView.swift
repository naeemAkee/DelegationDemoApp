//
//  HomeClosureView.swift
//  DelegationDemoApp
//
//  Created by Muhammad Naeem Akram on 01/09/2025.
//

import SwiftUI

// ===============================================================
// 2) CLOSURE CALLBACK EXAMPLE
// ---------------------------------------------------------------
// Closure here is the SwiftUI-friendly replacement for UIKit delegates.
// Child "calls back" into parent with data when some action occurs.
// Closest UIKit analogy: protocol + delegate pattern (didUpdateItem).
// ===============================================================

struct HomeClosureView: View {
    @State private var items: [Item] = [
        Item(id: UUID(), title: "Three", detail: "Third"),
        Item(id: UUID(), title: "Four", detail: "Fourth")
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(items) { item in
                        NavigationLink {
                            DetailClosureView(item: item) { updated in
                                if let i = items.firstIndex(where: { $0.id == updated.id }) {
                                    items[i] = updated
                                }
                            }
                        } label: {
                            ItemRow(item: item)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
            .navigationTitle("Home (Closure)")
        }
    }
}
