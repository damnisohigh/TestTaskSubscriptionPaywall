//
//  PurchaseService.swift
//  TestTaskSubscriptionPaywall
//
//  Created by DAMNISOHIGH on 17.12.2026.
//

import Foundation
import Observation

@MainActor
protocol PurchaseServicing {
    func purchase(_ plan: SubscriptionPlan) async throws
    func restorePurchases() async throws -> RestoreResult
}


@Observable
@MainActor
final class MockPurchaseService: PurchaseServicing {

    enum PurchaseOutcome: CaseIterable {
        case success
        case failure

        var title: String {
            switch self {
            case .success: "Success"
            case .failure: "Error"
            }
        }
    }

    enum RestoreOutcome: CaseIterable {
        case restored
        case nothingToRestore

        var title: String {
            switch self {
            case .restored: "Purchases restored"
            case .nothingToRestore: "No purchases"
            }
        }
    }

    var purchaseOutcome: PurchaseOutcome = .success
    var restoreOutcome: RestoreOutcome = .restored

    private let latency: Duration = .seconds(1.5)

    func purchase(_ plan: SubscriptionPlan) async throws {
        try await Task.sleep(for: latency)
        switch purchaseOutcome {
        case .success:
            print("[Mock] Purchased plan: \(plan.rawValue)")
        case .failure:
            throw PurchaseError(message: "Payment could not be completed. Please try again.")
        }
    }

    func restorePurchases() async throws -> RestoreResult {
        try await Task.sleep(for: latency)
        switch restoreOutcome {
        case .restored: return .restored
        case .nothingToRestore: return .nothingToRestore
        }
    }
}
