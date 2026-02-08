//
//  HealthData.swift
//  my_ios_health_app
//

import Foundation
import SwiftUI
import Combine

struct ActivityData: Identifiable {
    let id = UUID()
    let name: String
    let value: Double
    let goal: Double
    let unit: String
    let color: Color
    let icon: String
    
    var progress: Double {
        min(value / goal, 1.0)
    }
    
    var formattedValue: String {
        if value >= 1000 {
            return String(format: "%.1fK", value / 1000)
        }
        return String(format: "%.0f", value)
    }
}

struct HealthMetric: Identifiable {
    let id = UUID()
    let name: String
    let value: String
    let subtitle: String
    let icon: String
    let color: Color
    let trend: TrendDirection
    
    enum TrendDirection {
        case up, down, stable
        
        var icon: String {
            switch self {
            case .up: return "arrow.up.right"
            case .down: return "arrow.down.right"
            case .stable: return "arrow.right"
            }
        }
    }
}

struct HealthCategory: Identifiable {
    let id = UUID()
    let name: String
    let icon: String
    let color: Color
    let metrics: [String]
}

struct WeeklyData: Identifiable {
    let id = UUID()
    let day: String
    let value: Double
}

class HealthDataStore: ObservableObject {
    @Published var moveCalories: Double = 420
    @Published var exerciseMinutes: Double = 28
    @Published var standHours: Double = 10
    
    @Published var moveGoal: Double = 500
    @Published var exerciseGoal: Double = 30
    @Published var standGoal: Double = 12
    
    @Published var steps: Int = 8432
    @Published var stepGoal: Int = 10000
    @Published var distance: Double = 5.2
    @Published var heartRate: Int = 72
    @Published var sleepHours: Double = 7.5
    @Published var showGoalCelebration: Bool = false
    
    var stepProgress: Double {
        min(Double(steps) / Double(stepGoal), 1.0)
    }
    
    func addSteps(_ count: Int) {
        let wasUnderGoal = steps < stepGoal
        steps += count
        if wasUnderGoal && steps >= stepGoal {
            showGoalCelebration = true
        }
    }
    
    var activityRings: [ActivityData] {
        [
            ActivityData(name: "Move", value: moveCalories, goal: moveGoal, unit: "CAL", color: .red, icon: "flame.fill"),
            ActivityData(name: "Exercise", value: exerciseMinutes, goal: exerciseGoal, unit: "MIN", color: .green, icon: "figure.walk"),
            ActivityData(name: "Stand", value: standHours, goal: standGoal, unit: "HRS", color: .cyan, icon: "figure.stand")
        ]
    }
    
    var healthMetrics: [HealthMetric] {
        [
            HealthMetric(name: "Steps", value: "\(steps.formatted())", subtitle: "Today", icon: "figure.walk", color: .orange, trend: .up),
            HealthMetric(name: "Heart Rate", value: "\(heartRate)", subtitle: "BPM", icon: "heart.fill", color: .red, trend: .stable),
            HealthMetric(name: "Sleep", value: String(format: "%.1f hrs", sleepHours), subtitle: "Last night", icon: "bed.double.fill", color: .purple, trend: .up),
            HealthMetric(name: "Distance", value: String(format: "%.1f km", distance), subtitle: "Today", icon: "figure.walk.motion", color: .blue, trend: .up)
        ]
    }
    
    var weeklySteps: [WeeklyData] {
        [
            WeeklyData(day: "Mon", value: 7200),
            WeeklyData(day: "Tue", value: 9100),
            WeeklyData(day: "Wed", value: 6800),
            WeeklyData(day: "Thu", value: 8432),
            WeeklyData(day: "Fri", value: 5600),
            WeeklyData(day: "Sat", value: 10200),
            WeeklyData(day: "Sun", value: 8900)
        ]
    }
    
    let categories: [HealthCategory] = [
        HealthCategory(name: "Activity", icon: "flame.fill", color: .red, metrics: ["Steps", "Distance", "Flights Climbed"]),
        HealthCategory(name: "Body Measurements", icon: "figure.stand", color: .purple, metrics: ["Weight", "Height", "BMI"]),
        HealthCategory(name: "Heart", icon: "heart.fill", color: .red, metrics: ["Heart Rate", "Blood Pressure", "ECG"]),
        HealthCategory(name: "Nutrition", icon: "carrot.fill", color: .orange, metrics: ["Calories", "Protein", "Water"]),
        HealthCategory(name: "Respiratory", icon: "lungs.fill", color: .cyan, metrics: ["Respiratory Rate", "Oxygen Saturation"]),
        HealthCategory(name: "Sleep", icon: "bed.double.fill", color: .indigo, metrics: ["Sleep Duration", "Sleep Quality"]),
        HealthCategory(name: "Vitals", icon: "waveform.path.ecg", color: .green, metrics: ["Temperature", "Blood Glucose"]),
        HealthCategory(name: "Mental Wellbeing", icon: "brain.head.profile", color: .pink, metrics: ["Mindful Minutes", "Mood"])
    ]
}
