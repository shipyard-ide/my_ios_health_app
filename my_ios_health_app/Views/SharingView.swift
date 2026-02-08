//
//  SharingView.swift
//  my_ios_health_app
//

import SwiftUI

struct SharingView: View {
    @State private var showingAddSheet = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    SharingHeaderView()
                    
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Share with Others")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Text("Share health data with family, friends, or caregivers. They'll be able to see the data you choose to share.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        Button(action: { showingAddSheet = true }) {
                            HStack {
                                Image(systemName: "person.badge.plus")
                                Text("Share with Someone")
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(16)
                    
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Share with Your Doctor")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Text("Share your health data with healthcare providers to help them make better decisions about your care.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        Button(action: {}) {
                            HStack {
                                Image(systemName: "stethoscope")
                                Text("Connect with Provider")
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color(.systemGray5))
                            .foregroundColor(.primary)
                            .cornerRadius(12)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(16)
                    
                    SharedWithMeSection()
                    
                    ConnectedAppsSection()
                }
                .padding()
            }
            .background(Color(.systemBackground))
            .navigationTitle("Sharing")
            .sheet(isPresented: $showingAddSheet) {
                AddSharingContactView()
            }
        }
    }
}

struct SharingHeaderView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "person.2.circle.fill")
                .font(.system(size: 60))
                .foregroundStyle(.blue.gradient)
            
            Text("Health Sharing")
                .font(.title)
                .fontWeight(.bold)
            
            Text("Securely share your health data with people you trust")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
    }
}

struct SharedWithMeSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Shared with Me")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Spacer()
            }
            
            VStack(spacing: 12) {
                HStack {
                    Image(systemName: "person.circle.fill")
                        .font(.title)
                        .foregroundColor(.gray)
                    
                    VStack(alignment: .leading) {
                        Text("No one is sharing with you")
                            .font(.body)
                        Text("When someone shares their health data with you, it will appear here.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                }
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(12)
        }
    }
}

struct ConnectedAppsSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Apps & Services")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Spacer()
            }
            
            VStack(spacing: 0) {
                AppConnectionRow(
                    name: "Apple Watch",
                    icon: "applewatch",
                    isConnected: true,
                    dataTypes: "Activity, Heart Rate, Sleep"
                )
                
                Divider()
                    .padding(.leading, 56)
                
                AppConnectionRow(
                    name: "Fitness+",
                    icon: "figure.run",
                    isConnected: false,
                    dataTypes: "Workouts"
                )
                
                Divider()
                    .padding(.leading, 56)
                
                AppConnectionRow(
                    name: "Sleep",
                    icon: "bed.double.fill",
                    isConnected: true,
                    dataTypes: "Sleep Analysis"
                )
            }
            .background(Color(.systemGray6))
            .cornerRadius(12)
        }
    }
}

struct AppConnectionRow: View {
    let name: String
    let icon: String
    let isConnected: Bool
    let dataTypes: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
                .frame(width: 44)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(name)
                    .font(.body)
                
                Text(dataTypes)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            if isConnected {
                Text("Connected")
                    .font(.caption)
                    .foregroundColor(.green)
            }
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
    }
}

struct AddSharingContactView: View {
    @Environment(\.dismiss) var dismiss
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "person.badge.plus")
                    .font(.system(size: 50))
                    .foregroundColor(.blue)
                    .padding(.top, 40)
                
                Text("Share Your Health Data")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text("Search for a contact to share your health data with. They'll need to have an iPhone with iOS 15 or later.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                TextField("Search Contacts", text: $searchText)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
                
                Spacer()
                
                VStack(spacing: 12) {
                    Image(systemName: "person.crop.circle.badge.questionmark")
                        .font(.largeTitle)
                        .foregroundColor(.secondary)
                    
                    Text("No contacts found")
                        .font(.headline)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
            }
            .navigationTitle("Add Contact")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    SharingView()
}
