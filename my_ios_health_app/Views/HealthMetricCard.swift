//
//  HealthMetricCard.swift
//  my_ios_health_app
//

import SwiftUI

struct HealthMetricCard: View {
    let metric: HealthMetric
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: metric.icon)
                    .font(.title3)
                    .foregroundColor(metric.color)
                
                Spacer()
                
                Image(systemName: metric.trend.icon)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Text(metric.name)
                .font(.caption)
                .foregroundColor(.secondary)
            
            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text(metric.value)
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text(metric.subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .frame(height: 120)
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}

struct HealthMetricsGrid: View {
    let metrics: [HealthMetric]
    
    let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    var body: some View {
        LazyVGrid(columns: columns, spacing: 12) {
            ForEach(metrics) { metric in
                HealthMetricCard(metric: metric)
            }
        }
    }
}

struct LargeMetricCard: View {
    let title: String
    let value: String
    let subtitle: String
    let icon: String
    let color: Color
    let data: [WeeklyData]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundColor(color)
                
                Text(title)
                    .font(.headline)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.secondary)
            }
            
            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text(value)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            WeeklyBarChart(data: data, color: color)
                .frame(height: 80)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}

struct StepGoalCard: View {
    @ObservedObject var healthStore: HealthDataStore
    @State private var showingLogSheet = false
    @State private var animatedProgress: Double = 0
    
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Image(systemName: "figure.walk")
                    .font(.title3)
                    .foregroundColor(.orange)
                Text("Daily Step Goal")
                    .font(.headline)
                Spacer()
                Text("\(healthStore.stepGoal / 1000)K goal")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            HStack(spacing: 20) {
                // Progress ring
                ZStack {
                    Circle()
                        .stroke(Color.orange.opacity(0.2), lineWidth: 10)
                        .frame(width: 90, height: 90)
                    
                    Circle()
                        .trim(from: 0, to: animatedProgress)
                        .stroke(
                            healthStore.stepProgress >= 1.0
                                ? Color.green
                                : Color.orange,
                            style: StrokeStyle(lineWidth: 10, lineCap: .round)
                        )
                        .frame(width: 90, height: 90)
                        .rotationEffect(.degrees(-90))
                    
                    VStack(spacing: 2) {
                        Text("\(Int(healthStore.stepProgress * 100))%")
                            .font(.title3)
                            .fontWeight(.bold)
                        if healthStore.stepProgress >= 1.0 {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                                .font(.caption)
                        }
                    }
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("\(healthStore.steps.formatted())")
                        .font(.title)
                        .fontWeight(.bold)
                    Text("of \(healthStore.stepGoal.formatted()) steps")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    let remaining = max(healthStore.stepGoal - healthStore.steps, 0)
                    if remaining > 0 {
                        Text("\(remaining.formatted()) to go!")
                            .font(.caption)
                            .foregroundColor(.orange)
                            .fontWeight(.medium)
                    } else {
                        Text("Goal reached!")
                            .font(.caption)
                            .foregroundColor(.green)
                            .fontWeight(.bold)
                    }
                }
                
                Spacer()
            }
            
            Button {
                showingLogSheet = true
            } label: {
                HStack {
                    Image(systemName: "plus.circle.fill")
                    Text("Log Steps")
                        .fontWeight(.semibold)
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(Color.orange)
                .cornerRadius(12)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
        .onAppear {
            withAnimation(.easeOut(duration: 0.8)) {
                animatedProgress = healthStore.stepProgress
            }
        }
        .onChange(of: healthStore.steps) { _ in
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                animatedProgress = healthStore.stepProgress
            }
        }
        .sheet(isPresented: $showingLogSheet) {
            LogStepsSheet(healthStore: healthStore)
        }
    }
}

struct LogStepsSheet: View {
    @ObservedObject var healthStore: HealthDataStore
    @Environment(\.dismiss) var dismiss
    @State private var stepsToAdd: Int = 500
    
    private let presets = [250, 500, 1000, 2000, 5000]
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 28) {
                VStack(spacing: 8) {
                    Text("Add Steps")
                        .font(.title2)
                        .fontWeight(.bold)
                    Text("Current: \(healthStore.steps.formatted()) / \(healthStore.stepGoal.formatted())")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                // Step count with +/- buttons
                HStack(spacing: 24) {
                    Button {
                        if stepsToAdd > 100 { stepsToAdd -= 100 }
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .font(.system(size: 44))
                            .foregroundColor(.orange)
                    }
                    
                    VStack(spacing: 4) {
                        Text("\(stepsToAdd)")
                            .font(.system(size: 48, weight: .bold, design: .rounded))
                        Text("steps")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .frame(width: 140)
                    
                    Button {
                        stepsToAdd += 100
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 44))
                            .foregroundColor(.orange)
                    }
                }
                .padding(.vertical, 8)
                
                // Quick presets
                VStack(alignment: .leading, spacing: 8) {
                    Text("Quick Add")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    HStack(spacing: 8) {
                        ForEach(presets, id: \.self) { preset in
                            Button {
                                stepsToAdd = preset
                            } label: {
                                Text(preset >= 1000 ? "\(preset/1000)K" : "\(preset)")
                                    .font(.subheadline)
                                    .fontWeight(stepsToAdd == preset ? .bold : .regular)
                                    .foregroundColor(stepsToAdd == preset ? .white : .orange)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 10)
                                    .background(stepsToAdd == preset ? Color.orange : Color.orange.opacity(0.15))
                                    .cornerRadius(10)
                            }
                        }
                    }
                }
                
                Spacer()
                
                Button {
                    healthStore.addSteps(stepsToAdd)
                    dismiss()
                } label: {
                    HStack {
                        Image(systemName: "figure.walk")
                        Text("Save \(stepsToAdd) Steps")
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(14)
                }
            }
            .padding(24)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
        .presentationDetents([.medium])
    }
}

struct GoalCelebrationOverlay: View {
    let onDismiss: () -> Void
    
    @State private var showContent = false
    @State private var ringScale: CGFloat = 0.3
    @State private var confettiPieces: [CelebrationPiece] = []
    @State private var timer: Timer?
    
    private let colors: [Color] = [.orange, .green, .yellow, .red, .blue, .pink, .purple]
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.75)
                .ignoresSafeArea()
            
            ForEach(confettiPieces) { piece in
                Circle()
                    .fill(piece.color)
                    .frame(width: piece.size, height: piece.size)
                    .position(x: piece.x, y: piece.y)
            }
            
            if showContent {
                VStack(spacing: 20) {
                    ZStack {
                        Circle()
                            .stroke(Color.green, lineWidth: 6)
                            .frame(width: 120, height: 120)
                            .scaleEffect(ringScale)
                        
                        VStack(spacing: 4) {
                            Image(systemName: "trophy.fill")
                                .font(.system(size: 40))
                                .foregroundColor(.yellow)
                            Text("10K")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.green)
                        }
                    }
                    
                    Text("Goal Reached!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("You hit your daily step goal!")
                        .font(.title3)
                        .foregroundColor(.secondary)
                    
                    Text("Keep up the great work!")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    Button(action: onDismiss) {
                        Text("Celebrate!")
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .cornerRadius(14)
                    }
                    .padding(.top, 8)
                }
                .padding(32)
                .background(Color(.systemBackground))
                .cornerRadius(24)
                .shadow(radius: 20)
                .padding(.horizontal, 32)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                showContent = true
                ringScale = 1.0
            }
            startConfetti()
        }
        .onDisappear {
            timer?.invalidate()
        }
    }
    
    private func startConfetti() {
        for _ in 0..<30 {
            confettiPieces.append(makePiece())
        }
        timer = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { _ in
            if confettiPieces.count < 60 {
                confettiPieces.append(makePiece())
            }
            for i in confettiPieces.indices {
                confettiPieces[i].y += confettiPieces[i].speed
                confettiPieces[i].x += CGFloat.random(in: -1...1)
            }
            confettiPieces.removeAll { $0.y > 900 }
        }
    }
    
    private func makePiece() -> CelebrationPiece {
        CelebrationPiece(
            x: CGFloat.random(in: 0...UIScreen.main.bounds.width),
            y: CGFloat.random(in: -40...0),
            color: colors.randomElement()!,
            size: CGFloat.random(in: 4...10),
            speed: CGFloat.random(in: 2...6)
        )
    }
}

struct CelebrationPiece: Identifiable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
    let color: Color
    let size: CGFloat
    let speed: CGFloat
}

struct WeeklyBarChart: View {
    let data: [WeeklyData]
    let color: Color
    
    var maxValue: Double {
        data.map(\.value).max() ?? 1
    }
    
    var body: some View {
        HStack(alignment: .bottom, spacing: 8) {
            ForEach(data) { item in
                VStack(spacing: 4) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(color.opacity(0.8))
                        .frame(height: CGFloat(item.value / maxValue) * 60)
                    
                    Text(item.day)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
        }
    }
}

#Preview {
    let store = HealthDataStore()
    return VStack(spacing: 12) {
        HealthMetricsGrid(metrics: store.healthMetrics)
        LargeMetricCard(
            title: "Steps",
            value: "8,432",
            subtitle: "steps today",
            icon: "figure.walk",
            color: .orange,
            data: store.weeklySteps
        )
    }
    .padding()
}
