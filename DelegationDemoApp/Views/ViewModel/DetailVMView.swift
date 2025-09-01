//
//  DetailVMView.swift
//  DelegationDemoApp
//
//  Created by Muhammad Naeem Akram on 01/09/2025.
//

import SwiftUI

struct DetailVMView: View {
    @ObservedObject var vm: ItemsViewModel
    @State private var item: Item
    
    init(vm: ItemsViewModel, item: Item) {
        self.vm = vm
        _item = State(initialValue: item)
    }
    
    var body: some View {
        VStack(spacing: 16) {
            StyledTextField(placeholder: "Title", text: $item.title)
            StyledTextField(placeholder: "Detail", text: $item.detail)
            PrimaryButton(label: "Save to VM") {
                vm.update(item)
            }
            Spacer()
        }
        .padding()
        .navigationTitle("Detail (ViewModel)")
    }
}
