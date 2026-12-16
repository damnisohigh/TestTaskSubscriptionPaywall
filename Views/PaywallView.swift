//
//  PaywallView.swift
//  TestTaskSubscriptionPaywall
//
//  Created by DAMNISOHIGH on 17.12.2026.
//

import SwiftUI

struct PaywallView: View {
    let viewModel: PaywallViewModel
    let debugService: MockPurchaseService?

    private static let features = [
        "AI-Powered HD Restoration",
        "Exclusive Filters & Effects",
        "Magic Eraser For Object Removal",
        "Faster, High-Resolution Exports"
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    header
                    featureCard
                    filterPreviews
                    PlanSelectionView(
                        plans: viewModel.plans,
                        selectedPlan: viewModel.selectedPlan,
                        isDisabled: viewModel.isBusy,
                        onSelect: viewModel.selectPlan
                    )
                    purchaseSection
                    footer
                }
                .padding(20)
            }
            .background(background)
            .navigationTitle("Get Pro")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    if let debugService {
                        debugMenu(debugService)
                    }
                }
            }
            .alert(
                viewModel.alert?.title ?? "",
                isPresented: Binding(
                    get: { viewModel.alert != nil },
                    set: { if !$0 { viewModel.dismissAlert() } }
                ),
                actions: {
                    Button("OK", role: .cancel) {}
                },
                message: {
                    Text(viewModel.alert?.message ?? "")
                }
            )
        }
        .preferredColorScheme(.dark)
    }

    // MARK: - Sections
    private var header: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: "crown.fill")
                .font(.title2)
                .foregroundStyle(.white)
                .padding(12)
                .background(Color.brandGradient, in: Circle())

            Text("Unlock Pro & Elevate Your Edits")
                .font(.title.bold())
                .foregroundStyle(.white)

            Text("Upgrade to Artifex Pro and access exclusive AI tools, premium filters, HD restoration, and faster exports. Take your creativity to the next level.")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.7))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var featureCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Go Pro & Unlock AI Editing")
                .font(.headline)
                .foregroundStyle(.white)

            ForEach(Self.features, id: \.self) { feature in
                FeatureRow(title: feature)
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 24))
    }

    private var filterPreviews: some View {
        HStack(spacing: 12) {
            FilterPreviewTile(title: "200+ Filters", symbol: "camera.filters",
                              colors: [.purple, .pink])
            FilterPreviewTile(title: "AI Avatars", symbol: "person.crop.circle",
                              colors: [.indigo, .purple])
            FilterPreviewTile(title: "Exclusive Filters", symbol: "wand.and.sparkles",
                              colors: [.pink, .cyan])
        }
    }

    private var purchaseSection: some View {
        VStack(spacing: 12) {
            Button {
                Task { await viewModel.purchase() }
            } label: {
                HStack(spacing: 8) {
                    if viewModel.purchaseState == .loading {
                        ProgressView()
                            .tint(.white)
                    }
                    Text(viewModel.purchaseState == .loading ? "Processing…" : "Continue")
                }
            }
            .buttonStyle(PrimaryButtonStyle())
            .disabled(viewModel.isBusy)

            switch viewModel.purchaseState {
            case .failure(let error):
                Text(error.message)
                    .font(.footnote)
                    .foregroundStyle(.red)
                    .multilineTextAlignment(.center)
            case .success(let plan):
                Text("\(plan.title) plan is active.")
                    .font(.footnote)
                    .foregroundStyle(Color.brandCyan)
            case .idle, .loading:
                EmptyView()
            }
        }
    }

    private var footer: some View {
        VStack(spacing: 14) {
            Button {
                Task { await viewModel.restorePurchases() }
            } label: {
                HStack(spacing: 8) {
                    if viewModel.isRestoring {
                        ProgressView()
                            .tint(.white)
                    }
                    Text(viewModel.isRestoring ? "Restoring…" : "Restore Purchases")
                        .font(.subheadline.weight(.semibold))
                }
            }
            .buttonStyle(.plain)
            .foregroundStyle(.white)
            .disabled(viewModel.isBusy)

            HStack(spacing: 10) {
                Button("Terms of Use", action: viewModel.openTerms)
                Text("·")
                Button("Privacy Policy", action: viewModel.openPrivacyPolicy)
            }
            .buttonStyle(.plain)
            .font(.caption)
            .foregroundStyle(.white.opacity(0.6))
        }
        .padding(.top, 4)
    }

    // MARK: - Debug
    #if DEBUG
    private func debugMenu(_ service: MockPurchaseService) -> some View {
        Menu {
            Section("Purchase outcome") {
                ForEach(MockPurchaseService.PurchaseOutcome.allCases, id: \.self) { outcome in
                    Button((service.purchaseOutcome == outcome ? "✓ " : "") + outcome.title) {
                        service.purchaseOutcome = outcome
                    }
                }
            }
            Section("Restore outcome") {
                ForEach(MockPurchaseService.RestoreOutcome.allCases, id: \.self) { outcome in
                    Button((service.restoreOutcome == outcome ? "✓ " : "") + outcome.title) {
                        service.restoreOutcome = outcome
                    }
                }
            }
        } label: {
            Image(systemName: "ladybug")
        }
    }
    #else
    private func debugMenu(_ service: MockPurchaseService) -> some View {
        EmptyView()
    }
    #endif

    // MARK: - Background
    private var background: some View {
        LinearGradient(
            colors: [Color(red: 0.10, green: 0.08, blue: 0.22), .black],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }
}

#Preview {
    let service = MockPurchaseService()
    return PaywallView(
        viewModel: PaywallViewModel(purchaseService: service),
        debugService: service
    )
}
