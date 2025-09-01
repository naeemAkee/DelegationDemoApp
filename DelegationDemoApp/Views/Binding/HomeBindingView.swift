//
//  HomeBindingView.swift
//  DelegationDemoApp
//
//  Created by Muhammad Naeem Akram on 01/09/2025.
//

import SwiftUI

// ===============================================================
// 1) BINDING EXAMPLE
// ---------------------------------------------------------------
// Binding in SwiftUI is like passing a "reference" of a property.
// Parent owns the data, child can mutate it directly.
// Closest UIKit analogy: passing an `inout` reference instead of delegate.
// ===============================================================

struct HomeBindingView: View {
    @State private var items: [Item] = [
        Item(id: UUID(), title: "One", detail: "First"),
        Item(id: UUID(), title: "Two", detail: "Second")
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(items.indices, id: \.self) { index in
                        NavigationLink {
                            DetailBindingView(item: $items[index])
                        } label: {
                            ItemRow(item: items[index])
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
            .navigationTitle("Home (Binding)")
        }
    }
}
