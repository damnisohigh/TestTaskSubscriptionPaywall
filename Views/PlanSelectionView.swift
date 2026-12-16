//
//  PlanSelectionView.swift
//  TestTaskSubscriptionPaywall
//
//  Created by DAMNISOHIGH on 17.12.2026.
//

import SwiftUI

struct PlanSelectionView: View {
    let plans: [SubscriptionPlan]
    let selectedPlan: SubscriptionPlan
    let isDisabled: Bool
    let onSelect: (SubscriptionPlan) -> Void

    var body: some View {
        VStack(spacing: 12) {
            ForEach(plans) { plan in
                PlanCard(plan: plan, isSelected: plan == selectedPlan) {
                    onSelect(plan)
                }
                .disabled(isDisabled)
            }
        }
    }
}

private struct PlanCard: View {
    let plan: SubscriptionPlan
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.title3)
                    .foregroundStyle(isSelected ? Color.brandCyan : .secondary)

                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 8) {
                        Text(plan.title)
                            .font(.headline)
                        if let badge = plan.badge {
                            Text(badge)
                                .font(.caption2.bold())
                                .padding(.horizontal, 8)
                                .padding(.vertical, 2)
                                .background(Color.brandPink, in: Capsule())
                        }
                    }
                    Text(plan.subtitle)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Text(plan.priceText)
                    .font(.title3.bold())
            }
            .foregroundStyle(.white)
            .padding(16)
            .background(.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 18))
            .overlay(
                RoundedRectangle(cornerRadius: 18)
                    .strokeBorder(
                        isSelected ? Color.brandCyan : Color.white.opacity(0.12),
                        lineWidth: isSelected ? 2 : 1
                    )
            )
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
