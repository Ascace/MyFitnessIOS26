//
//  StartWorkoutView.swift
//  IOSW26MyFitness
//
//  Created by user292676 on 2/10/26.
//

import SwiftUI

struct StartWorkoutView: View {

    let activity: WorkoutActivity

    @State private var isRunning = false

    var body: some View {
        VStack(spacing: 20) {
            Spacer()

            Image(systemName: activity.systemImage)
                .font(.system(size: 70, weight: .semibold))
                .foregroundColor(.green)

            Text(activity.name)
                .font(.system(size: 34, weight: .bold))
                .foregroundColor(.white)

            Text(isRunning ? "Workout in progress..." : "Ready to start")
                .foregroundColor(.gray)

            Button(isRunning ? "Stop" : "Start") {
                isRunning.toggle()
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(isRunning ? Color.red : Color.green)
            .foregroundColor(.black)
            .cornerRadius(12)
            .padding(.horizontal)

            Spacer()
        }
        .background(Color.black)
        .navigationTitle(activity.name)
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(.dark)
    }
}

#Preview {
    NavigationStack {
        StartWorkoutView(activity: WorkoutActivity(name: "Hiking", systemImage: "figure.hiking"))
    }
    .preferredColorScheme(.dark)
}


