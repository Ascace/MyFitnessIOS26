//
//  WorkoutListView.swift
//  IOSW26MyFitness
//
//  Created by user292676 on 2/10/26.
//

import SwiftUI

struct WorkoutListView: View {

    let activity: WorkoutActivity

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 22)
                .fill(Color(red: 0.10, green: 0.18, blue: 0.10))

            HStack(spacing: 14) {
                Image(systemName: activity.systemImage)
                    .font(.system(size: 34, weight: .semibold))
                    .foregroundColor(.green)

                Text(activity.name)
                    .font(.system(size: 26, weight: .bold))
                    .foregroundColor(.white)

                Spacer()

                ZStack {
                    Circle()
                        .fill(Color.green)
                        .frame(width: 54, height: 54)

                    Image(systemName: "play.fill")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundColor(.black)
                        .padding(.leading, 2)
                }
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 20)
        }
        .frame(height: 125)
    }
}

#Preview {
    WorkoutListView(activity: WorkoutActivity(name: "Hiking", systemImage: "figure.hiking"))
        .padding()
        .background(Color.black)
        .preferredColorScheme(.dark)
}


