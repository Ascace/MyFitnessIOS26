//
//  LoginView.swift
//  IOSW26MyFitness
//
//  Created by user292676 on 2/10/26.
//

import SwiftUI

struct LoginView: View {

    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage: String?
    @State private var successMessage: String?

    var body: some View {
        Form {
            Section("Login") {
                TextField("Enter Email", text: $email)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .keyboardType(.emailAddress)
                    .foregroundColor(.white)

                SecureField("Enter Password (Min 6 chars)", text: $password)
                    .foregroundColor(.white)
            }
            .listRowBackground(Color(.secondarySystemBackground))

            if let errorMessage = errorMessage {
                Text(errorMessage).foregroundColor(.red)
            }

            if let successMessage = successMessage {
                Text(successMessage).foregroundColor(.green)
            }

            Button("Login") {
                errorMessage = nil
                successMessage = nil

                if email.trimmingCharacters(in: .whitespaces).isEmpty {
                    errorMessage = "Email is required"
                    return
                }

                if !email.contains("@") {
                    errorMessage = "Email must contain @"
                    return
                }

                if password.count < 6 {
                    errorMessage = "Password must be at least 6 characters"
                    return
                }

                successMessage = "Login button pressed"
            }
            .disabled(email.isEmpty || password.isEmpty)
            .frame(maxWidth: .infinity, alignment: .center)
            .padding()
            .background(Color.blue)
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
    LoginView().preferredColorScheme(.dark)
}

