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
