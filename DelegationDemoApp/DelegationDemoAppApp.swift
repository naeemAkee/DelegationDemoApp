//
//  DelegationDemoAppApp.swift
//  DelegationDemoApp
//
//  Created by Muhammad Naeem Akram on 01/09/2025.
//

import SwiftUI

// ===============================================================
// ROOT APP → Pick which demo to run
// ---------------------------------------------------------------
// Open the app → bottom TabView lets you switch approaches.
// ===============================================================

@main
struct DelegationDemoApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                HomeBindingView()
                    .tabItem {
                        Label("Binding", systemImage: "link")
                    }
                
                HomeClosureView()
                    .tabItem {
                        Label("Closure", systemImage: "arrowshape.turn.up.right")
                    }
                
                HomeVMView()
                    .tabItem {
                        Label("ViewModel", systemImage: "person.3")
                    }
            }
        }
    }
}
