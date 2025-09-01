//
//  ItemsViewModel.swift
//  DelegationDemoApp
//
//  Created by Muhammad Naeem Akram on 01/09/2025.
//

import Foundation

final class ItemsViewModel: ObservableObject {
    @Published var items: [Item] = [
        Item(id: UUID(), title: "Five", detail: "Fifth"),
        Item(id: UUID(), title: "Six", detail: "Sixth")
    ]
    
    func update(_ item: Item) {
        guard let i = items.firstIndex(where: { $0.id == item.id }) else { return }
        items[i] = item
    }
}
