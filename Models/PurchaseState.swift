//
//  PurchaseState.swift
//  TestTaskSubscriptionPaywall
//
//  Created by DAMNISOHIGH on 17.12.2026.
//

import Foundation

enum PurchaseState: Equatable {
    case idle
    case loading
    case success(SubscriptionPlan)
    case failure(PurchaseError)
}

struct PurchaseError: LocalizedError, Equatable {
    let message: String

    var errorDescription: String? { message }
}

enum RestoreResult: Equatable {
    case restored
    case nothingToRestore
}

struct AlertItem: Equatable {
    let title: String
    let message: String
}
