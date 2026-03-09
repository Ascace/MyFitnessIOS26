//
//  ProfileView.swift
//  IOSW26MyFitness
//
//  Created by user292676 on 2/10/26.
//

import SwiftUI

struct ProfileView: View {

    @State private var email = "example@email.com"
    @State private var displayName = "My Name"

    @State private var newName = ""
    @State private var message: String?

    var body: some View {
        Form {
            Section("Profile") {
                Text("Email: \(email)")
                    .foregroundColor(.white)

                Text("Display Name: \(displayName)")
                    .foregroundColor(.white)
            }
            .listRowBackground(Color(.secondarySystemBackground))

            Section("Update Display Name") {
                TextField("New Display Name", text: $newName)
                    .foregroundColor(.white)

                Button("Save") {
                    message = nil

                    if newName.trimmingCharacters(in: .whitespaces).isEmpty {
                        message = "Display Name cannot be empty"
                        return
                    }

                    displayName = newName
                    newName = ""
                    message = "Saved"
                }
                .disabled(newName.isEmpty)
                .frame(maxWidth: .infinity, alignment: .center)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(8)
            }
            .listRowBackground(Color(.secondarySystemBackground))

            if let message = message {
                Text(message)
                    .foregroundColor(message.contains("Saved") ? .green : .red)
            }

            Button("Sign Out") {
                message = "Signed out"
            }
            .frame(maxWidth: .infinity, alignment: .center)
            .padding()
            .background(Color.red)
            .foregroundColor(.white)
            .cornerRadius(8)
            .listRowBackground(Color(.secondarySystemBackground))
        }
        .scrollContentBackground(.hidden)
        .background(Color.black)
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ProfileView().preferredColorScheme(.dark)
}


