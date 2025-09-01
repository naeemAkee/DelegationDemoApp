//
//  HomeVMView.swift
//  DelegationDemoApp
//
//  Created by Muhammad Naeem Akram on 01/09/2025.
//

import SwiftUI

// ===============================================================
// 3) OBSERVABLEOBJECT (VIEWMODEL) EXAMPLE
// ---------------------------------------------------------------
// This is the "shared data store" pattern.
// Parent and child both talk to a ViewModel (ObservableObject).
// Closest UIKit analogy: using a shared model + NotificationCenter/KVO,
// or a Presenter/Interactor in MVVM/MVP.
// ===============================================================

struct HomeVMView: View {
    @StateObject private var vm = ItemsViewModel()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(vm.items) { item in
                        NavigationLink {
                            DetailVMView(vm: vm, item: item)
                        } label: {
                            ItemRow(item: item)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
            .navigationTitle("Home (ViewModel)")
        }
    }
}
