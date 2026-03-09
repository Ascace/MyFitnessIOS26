//
//  WorkoutPickerView.swift
//  IOSW26MyFitness
//
//  Created by user292676 on 2/10/26.
//

import SwiftUI

struct WorkoutPickerView: View {

    private let activities: [WorkoutActivity] = [
        WorkoutActivity(name: "Hiking", systemImage: "figure.hiking"),
        WorkoutActivity(name: "Outdoor Walk", systemImage: "figure.walk"),
        WorkoutActivity(name: "Outdoor Run", systemImage: "figure.run"),
        WorkoutActivity(name: "Cycling", systemImage: "bicycle"),
        WorkoutActivity(name: "Strength Training", systemImage: "dumbbell"),
        WorkoutActivity(name: "Yoga", systemImage: "figure.yoga"),
        WorkoutActivity(name: "Swimming", systemImage: "figure.pool.swim"),
        WorkoutActivity(name: "Rowing", systemImage: "figure.rower"),
        WorkoutActivity(name: "Stair Stepper", systemImage: "figure.stair.stepper"),
        WorkoutActivity(name: "Elliptical", systemImage: "figure.elliptical")
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 14) {
                    ForEach(activities) { item in
                        NavigationLink {
                            StartWorkoutView(activity: item)
                        } label: {
                            WorkoutListView(activity: item)
                        }
                        .buttonStyle(.plain)
                    }

                }
                .padding(.horizontal)
                .padding(.top, 10)
                .padding(.bottom, 20)
            }
            .background(Color.black)
            .navigationTitle("Workout")
            .navigationBarTitleDisplayMode(.large)
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    WorkoutPickerView()
        .preferredColorScheme(.dark)
}

