//
//  DetailBindingView.swift
//  DelegationDemoApp
//
//  Created by Muhammad Naeem Akram on 01/09/2025.
//

import SwiftUI

struct DetailBindingView: View {
    @Binding var item: Item
    
    var body: some View {
        VStack(spacing: 16) {
            StyledTextField(placeholder: "Title", text: $item.title)
            StyledTextField(placeholder: "Detail", text: $item.detail)
            Spacer()
        }
        .padding()
        .navigationTitle("Detail (Binding)")
    }
}
