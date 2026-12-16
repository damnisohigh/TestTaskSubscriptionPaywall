//
//  PaywallViewModel.swift
//  TestTaskSubscriptionPaywall
//
//  Created by DAMNISOHIGH on 17.12.2026.
//

import Foundation
import Observation

@Observable
@MainActor
final class PaywallViewModel {

    // MARK: - State
    private(set) var selectedPlan: SubscriptionPlan = .yearly
    private(set) var purchaseState: PurchaseState = .idle
    private(set) var isRestoring = false
    private(set) var alert: AlertItem?

    let plans = SubscriptionPlan.allCases

    var isBusy: Bool {
        purchaseState == .loading || isRestoring
    }

    // MARK: - Dependencies
    private let purchaseService: PurchaseServicing

    init(purchaseService: PurchaseServicing) {
        self.purchaseService = purchaseService
    }

    // MARK: - Actions
    func selectPlan(_ plan: SubscriptionPlan) {
        guard !isBusy else { return }
        selectedPlan = plan
        if case .failure = purchaseState {
            purchaseState = .idle
        }
    }

    func purchase() async {
        guard !isBusy else { return }
        let plan = selectedPlan
        purchaseState = .loading
        do {
            try await purchaseService.purchase(plan)
            purchaseState = .success(plan)
        } catch {
            purchaseState = .failure(PurchaseError(message: error.localizedDescription))
        }
    }

    func restorePurchases() async {
        guard !isBusy else { return }
        isRestoring = true
        defer { isRestoring = false }

        do {
            switch try await purchaseService.restorePurchases() {
            case .restored:
                alert = AlertItem(title: "Purchases restored",
                                  message: "Your Pro features are active again.")
            case .nothingToRestore:
                alert = AlertItem(title: "No purchases found",
                                  message: "We couldn't find any previous purchases for this Apple ID.")
            }
        } catch {
            alert = AlertItem(title: "Restore failed", message: error.localizedDescription)
        }
    }

    func openPrivacyPolicy() {
        alert = AlertItem(title: "Privacy Policy",
                          message: "In the release build this opens the Privacy Policy page.")
    }

    func openTerms() {
        alert = AlertItem(title: "Terms of Use",
                          message: "In the release build this opens the Terms of Use page.")
    }

    func dismissAlert() {
        alert = nil
    }
}
