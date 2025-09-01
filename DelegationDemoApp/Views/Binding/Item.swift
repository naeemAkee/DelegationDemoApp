//
//  Item.swift
//  DelegationDemoApp
//
//  Created by Muhammad Naeem Akram on 01/09/2025.
//

import Foundation

// MARK: - Common Data Model
struct Item: Identifiable, Equatable {
    let id: UUID
    var title: String
    var detail: String
}
