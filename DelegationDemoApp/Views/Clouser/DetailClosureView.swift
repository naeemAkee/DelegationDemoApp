//
//  DetailClosureView.swift
//  DelegationDemoApp
//
//  Created by Muhammad Naeem Akram on 01/09/2025.
//

import SwiftUI

struct DetailClosureView: View {
    @State private var item: Item
    var onSave: (Item) -> Void
    
    init(item: Item, onSave: @escaping (Item) -> Void) {
        _item = State(initialValue: item)
        self.onSave = onSave
    }
    
    var body: some View {
        VStack(spacing: 16) {
            StyledTextField(placeholder: "Title", text: $item.title)
            StyledTextField(placeholder: "Detail", text: $item.detail)
            PrimaryButton(label: "Save") {
                onSave(item) // callback
            }
            Spacer()
        }
        .padding()
        .navigationTitle("Detail (Closure)")
    }
}
