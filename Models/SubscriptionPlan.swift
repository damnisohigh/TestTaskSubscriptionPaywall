//
//  SubscriptionPlan.swift
//  TestTaskSubscriptionPaywall
//
//  Created by DAMNISOHIGH on 17.12.2026.
//

import Foundation

enum SubscriptionPlan: String, CaseIterable, Identifiable, Hashable {
    case yearly
    case monthly
    case weekly
    

    var id: String { rawValue }

    var title: String {
        switch self {
        case .yearly: "Yearly"
        case .monthly: "Monthly"
        case .weekly: "Weekly"
        }
    }

    var subtitle: String {
        switch self {
        case .yearly: "Pay for a full year"
        case .monthly: "Monthly"
        case .weekly: "Billed every week"
        }
    }

    var priceText: String {
        switch self {
        case .yearly: "$84/Y"
        case .monthly: "$10/M"
        case .weekly: "$2.50/W"
        }
    }

    var badge: String? {
        switch self {
        case .yearly: "Save 80%"
        case .weekly: nil
        case .monthly: nil
        }
    }
}

