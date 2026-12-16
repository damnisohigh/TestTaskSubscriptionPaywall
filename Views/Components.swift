//
//  Components.swift
//  TestTaskSubscriptionPaywall
//
//  Created by DAMNISOHIGH on 17.12.2026.
//

import SwiftUI

// MARK: - Brand colors
extension Color {
    static let brandPink = Color(red: 0.80, green: 0.25, blue: 0.85)
    static let brandCyan = Color(red: 0.35, green: 0.85, blue: 0.95)
}

extension Color {
    static var brandGradient: LinearGradient {
        LinearGradient(
            colors: [.brandPink, .brandCyan],
            startPoint: .leading,
            endPoint: .trailing
        )
    }
}

// MARK: - Button style
struct PrimaryButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(Color.brandGradient, in: Capsule())
            .opacity(isEnabled ? (configuration.isPressed ? 0.8 : 1) : 0.5)
    }
}

// MARK: - Filter preview tile
struct FilterPreviewTile: View {
    let title: String
    let symbol: String
    let colors: [Color]

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(LinearGradient(colors: colors,
                                         startPoint: .topLeading,
                                         endPoint: .bottomTrailing))
                Image(systemName: symbol)
                    .font(.title)
                    .foregroundStyle(.white.opacity(0.9))
            }
            .aspectRatio(1, contentMode: .fit)

            Text(title)
                .font(.caption)
                .foregroundStyle(.white.opacity(0.7))
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity)
    }
}
