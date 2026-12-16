//
//  TestTaskSubscriptionPaywallApp.swift
//  TestTaskSubscriptionPaywall
//
//  Created by DAMNISOHIGH on 17.12.2026.
//

import SwiftUI

@main
struct AIPhotoEditorApp: App {
    @State private var viewModel: PaywallViewModel
    private let service: MockPurchaseService

    init() {
        let service = MockPurchaseService()
        self.service = service
        _viewModel = State(initialValue: PaywallViewModel(purchaseService: service))
    }

    var body: some Scene {
        WindowGroup {
            PaywallView(viewModel: viewModel, debugService: service)
        }
    }
}
