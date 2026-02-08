//
//  BrowseView.swift
//  my_ios_health_app
//

import SwiftUI

struct BrowseView: View {
    @ObservedObject var healthStore: HealthDataStore
    @State private var searchText = ""
    
    var filteredCategories: [HealthCategory] {
        if searchText.isEmpty {
            return healthStore.categories
        }
        return healthStore.categories.filter { category in
            category.name.localizedCaseInsensitiveContains(searchText) ||
            category.metrics.contains { $0.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(filteredCategories) { category in
                        NavigationLink(destination: CategoryDetailView(category: category)) {
                            CategoryRow(category: category)
                        }
                    }
                } header: {
                    Text("Health Categories")
                        .font(.headline)
                        .foregroundColor(.primary)
                        .textCase(nil)
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Browse")
            .searchable(text: $searchText, prompt: "Search Health Data")
        }
    }
}

struct CategoryRow: View {
    let category: HealthCategory
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(category.color.opacity(0.2))
                    .frame(width: 40, height: 40)
                
                Image(systemName: category.icon)
                    .font(.title3)
                    .foregroundColor(category.color)
            }
            
            VStack(alignment: .leading, spacing: 2) {
                Text(category.name)
                    .font(.body)
                
                Text("\(category.metrics.count) data types")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

struct CategoryDetailView: View {
    let category: HealthCategory
    
    var body: some View {
        List {
            Section {
                HStack(spacing: 16) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(category.color.opacity(0.2))
                            .frame(width: 60, height: 60)
                        
                        Image(systemName: category.icon)
                            .font(.title)
                            .foregroundColor(category.color)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(category.name)
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Text("Track and monitor your \(category.name.lowercased()) data")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.vertical, 8)
            }
            
            Section("Data Types") {
                ForEach(category.metrics, id: \.self) { metric in
                    NavigationLink(destination: MetricDetailView(metricName: metric, color: category.color)) {
                        HStack {
                            Text(metric)
                            Spacer()
                            Text("No Data")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            
            Section {
                Button(action: {}) {
                    HStack {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(.blue)
                        Text("Add Data")
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle(category.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct MetricDetailView: View {
    let metricName: String
    let color: Color
    @State private var selectedPeriod = "Week"
    let periods = ["Day", "Week", "Month", "Year"]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Picker("Period", selection: $selectedPeriod) {
                    ForEach(periods, id: \.self) { period in
                        Text(period).tag(period)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                
                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        Text("No Data Available")
                            .font(.title2)
                            .fontWeight(.bold)
                        Spacer()
                    }
                    
                    Text("You haven't recorded any \(metricName.lowercased()) data yet. Add data manually or connect a compatible device.")
                        .font(.body)
                        .foregroundColor(.secondary)
                    
                    Button(action: {}) {
                        HStack {
                            Image(systemName: "plus.circle.fill")
                            Text("Add \(metricName) Data")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(color)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(16)
                .padding(.horizontal)
                
                VStack(alignment: .leading, spacing: 12) {
                    Text("About \(metricName)")
                        .font(.headline)
                    
                    Text("Track your \(metricName.lowercased()) to monitor your health over time. This data can be recorded manually or automatically by connected devices and apps.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(16)
                .padding(.horizontal)
                
                Spacer()
            }
            .padding(.top)
        }
        .background(Color(.systemBackground))
        .navigationTitle(metricName)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {}) {
                    Image(systemName: "square.and.arrow.up")
                }
            }
        }
    }
}

#Preview {
    BrowseView(healthStore: HealthDataStore())
}
