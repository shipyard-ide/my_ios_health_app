//
//  SummaryView.swift
//  my_ios_health_app
//

import SwiftUI

struct SummaryView: View {
    @ObservedObject var healthStore: HealthDataStore
    @State private var showingProfile = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                ScrollView {
                    VStack(spacing: 20) {
                        ActivitySummaryCard(activities: healthStore.activityRings)
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Highlights")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            HealthMetricsGrid(metrics: healthStore.healthMetrics)
                        }
                        
                        StepGoalCard(healthStore: healthStore)
                        
                        LargeMetricCard(
                            title: "Steps",
                            value: healthStore.steps.formatted(),
                            subtitle: "steps today",
                            icon: "figure.walk",
                            color: .orange,
                            data: healthStore.weeklySteps
                        )
                        
                        TrendsSummaryView()
                        
                        FavoritesSection()
                    }
                    .padding()
                }
                .background(Color(.systemBackground))
                
                if healthStore.showGoalCelebration {
                    GoalCelebrationOverlay {
                        withAnimation { healthStore.showGoalCelebration = false }
                    }
                    .transition(.opacity)
                }
            }
            .navigationTitle("Summary")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingProfile = true }) {
                        Image(systemName: "person.circle.fill")
                            .font(.title2)
                            .foregroundColor(.blue)
                    }
                }
            }
            .sheet(isPresented: $showingProfile) {
                ProfileView()
            }
        }
    }
}

struct TrendsSummaryView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Trends")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Spacer()
                
                Text("Show More")
                    .font(.subheadline)
                    .foregroundColor(.blue)
            }
            
            HStack(spacing: 12) {
                TrendCard(
                    title: "Walking + Running",
                    value: "+12%",
                    period: "vs last week",
                    isPositive: true
                )
                
                TrendCard(
                    title: "Resting Heart Rate",
                    value: "-3 BPM",
                    period: "vs last month",
                    isPositive: true
                )
            }
        }
    }
}

struct TrendCard: View {
    let title: String
    let value: String
    let period: String
    let isPositive: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
                .lineLimit(1)
            
            Text(value)
                .font(.title3)
                .fontWeight(.bold)
                .foregroundColor(isPositive ? .green : .red)
            
            Text(period)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct FavoritesSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Favorites")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Spacer()
                
                Button("Edit") { }
                    .font(.subheadline)
            }
            
            VStack(spacing: 8) {
                FavoriteRow(icon: "heart.fill", title: "Heart Rate", value: "72 BPM", color: .red)
                FavoriteRow(icon: "bed.double.fill", title: "Sleep", value: "7h 30m", color: .purple)
                FavoriteRow(icon: "drop.fill", title: "Water", value: "6 glasses", color: .blue)
            }
        }
    }
}

struct FavoriteRow: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(color)
                .frame(width: 32)
            
            Text(title)
                .font(.body)
            
            Spacer()
            
            Text(value)
                .font(.body)
                .foregroundColor(.secondary)
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct ProfileView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack(spacing: 16) {
                        Image(systemName: "person.circle.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.blue)
                        
                        VStack(alignment: .leading) {
                            Text("Health Profile")
                                .font(.title2)
                                .fontWeight(.bold)
                            Text("View and update your details")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                Section("Health Details") {
                    ProfileRow(label: "Date of Birth", value: "Jan 1, 1990")
                    ProfileRow(label: "Sex", value: "Male")
                    ProfileRow(label: "Blood Type", value: "O+")
                    ProfileRow(label: "Height", value: "5' 10\"")
                    ProfileRow(label: "Weight", value: "165 lbs")
                }
                
                Section("Medical ID") {
                    HStack {
                        Image(systemName: "staroflife.fill")
                            .foregroundColor(.red)
                        Text("Set Up Medical ID")
                    }
                }
                
                Section("Privacy") {
                    HStack {
                        Image(systemName: "hand.raised.fill")
                            .foregroundColor(.blue)
                        Text("Apps & Services")
                    }
                    HStack {
                        Image(systemName: "square.and.arrow.up")
                            .foregroundColor(.green)
                        Text("Export Health Data")
                    }
                }
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

struct ProfileRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
            Spacer()
            Text(value)
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    SummaryView(healthStore: HealthDataStore())
}
