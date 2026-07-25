//
//  DashboardView.swift
//  FitTrack
//
//  Created by Vishnuvardhan Reddy on 24/07/2026.
//

import SwiftUI

struct DashboardView: View {
    let workouts: [Workout]
    
    var todaysWorkouts: [Workout] {
        workouts.filter { Calendar.current.isDateInToday($0.createdDate) }
    }
    
    var uniqueDaysCount: Int {
        let calendar = Calendar.current
        let dayComponents = workouts.map { calendar.startOfDay(for: $0.createdDate) }
        return Set(dayComponents).count
    }
    
    var averageDuration: Double {
        guard !workouts.isEmpty else { return 0.0 }
        let totalMinutes = workouts.reduce(0) { $0 + $1.durationInMinutes }
        return Double(totalMinutes) / Double(workouts.count)
    }
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                ReusableCountCard(title: "Today's Workout Count", count: todaysWorkouts.count)
                ReusableCountCard(title: "Total Workouts", count: workouts.count)
                
                VStack {
                    Text("Quick Summary")
                        .font(.title)
                        .fontWeight(.bold)
                        .padding(.vertical, 2)
                    Text("Total Number of workout days: \(uniqueDaysCount)")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(.secondary)
                    
                    Text("Average Workout Duration: \(averageDuration.formatted(.number.precision(.fractionLength(0...2)))) min")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding()
                .background(.thinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .circular))
                
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .navigationTitle(Text("Dashboard"))
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct ReusableCountCard: View {
    let title: String
    let count: Int
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(.title)
                .fontWeight(.bold)
            Text("\(count)")
                .font(.system(size: 108, weight: .bold))
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .center)
        }
        .padding()
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    @Previewable var workouts: [Workout] = [
            Workout(
                id: UUID(),
                title: "Running",
                durationInMinutes: 30,
                createdDate: Date()
            )
        ]
    DashboardView(workouts: workouts)
}
