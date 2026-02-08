//
//  ActivityRingsView.swift
//  my_ios_health_app
//

import SwiftUI

struct ActivityRingsView: View {
    let activities: [ActivityData]
    let size: CGFloat
    
    init(activities: [ActivityData], size: CGFloat = 150) {
        self.activities = activities
        self.size = size
    }
    
    var body: some View {
        ZStack {
            ForEach(Array(activities.enumerated()), id: \.element.id) { index, activity in
                RingView(
                    progress: activity.progress,
                    color: activity.color,
                    lineWidth: size * 0.1,
                    size: size - CGFloat(index) * (size * 0.22)
                )
            }
        }
        .frame(width: size, height: size)
    }
}

struct RingView: View {
    let progress: Double
    let color: Color
    let lineWidth: CGFloat
    let size: CGFloat
    
    @State private var animatedProgress: Double = 0
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(color.opacity(0.2), lineWidth: lineWidth)
            
            Circle()
                .trim(from: 0, to: animatedProgress)
                .stroke(
                    AngularGradient(
                        gradient: Gradient(colors: [color, color.opacity(0.8)]),
                        center: .center,
                        startAngle: .degrees(0),
                        endAngle: .degrees(360 * animatedProgress)
                    ),
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
            
            if animatedProgress > 0 {
                Circle()
                    .fill(color)
                    .frame(width: lineWidth, height: lineWidth)
                    .offset(y: -size / 2 + lineWidth / 2)
                    .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 2)
            }
        }
        .frame(width: size, height: size)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.0).delay(0.2)) {
                animatedProgress = progress
            }
        }
    }
}

struct ActivityRingLegend: View {
    let activities: [ActivityData]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ForEach(activities) { activity in
                HStack(spacing: 12) {
                    Circle()
                        .fill(activity.color)
                        .frame(width: 12, height: 12)
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text(activity.name.uppercased())
                            .font(.caption2)
                            .fontWeight(.semibold)
                            .foregroundColor(.secondary)
                        
                        HStack(alignment: .firstTextBaseline, spacing: 4) {
                            Text(activity.formattedValue)
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text("/\(Int(activity.goal)) \(activity.unit)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    Spacer()
                }
            }
        }
    }
}

struct ActivitySummaryCard: View {
    let activities: [ActivityData]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Activity")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.secondary)
            }
            
            HStack(spacing: 24) {
                ActivityRingsView(activities: activities, size: 140)
                
                ActivityRingLegend(activities: activities)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}

#Preview {
    let store = HealthDataStore()
    return ActivitySummaryCard(activities: store.activityRings)
        .padding()
}
