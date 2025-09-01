//
//  ItemRow.swift
//  DelegationDemoApp
//
//  Created by Muhammad Naeem Akram on 01/09/2025.
//

import SwiftUI

// MARK: - Styled Components
struct ItemRow: View {
    var item: Item
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(item.title)
                .font(.headline)
                .foregroundColor(.primary)
            Text(item.detail)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(radius: 3, x: 0, y: 2)
    }
}
