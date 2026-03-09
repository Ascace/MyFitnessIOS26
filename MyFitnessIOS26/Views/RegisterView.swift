//
//  RegisterView.swift
//  IOSW26MyFitness
//
import SwiftUI

struct RegisterView: View {

    @State private var email = ""
    @State private var password = ""
    @State private var displayName = ""
    @State private var errorMessage: String?
    @State private var successMessage: String?

    var body: some View {
        Form {
            Section("Create Account") {
                TextField("Enter Email", text: $email)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .keyboardType(.emailAddress)
                    .foregroundColor(.white)

                SecureField("Enter Password (Min 6 chars)", text: $password)
                    .foregroundColor(.white)

                TextField("Enter Display Name", text: $displayName)
                    .foregroundColor(.white)
            }
            .listRowBackground(Color(.secondarySystemBackground))

            if let errorMessage = errorMessage {
                Text(errorMessage).foregroundColor(.red)
            }

            if let successMessage = successMessage {
                Text(successMessage).foregroundColor(.green)
            }

            Button("Sign Up") {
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

                if displayName.trimmingCharacters(in: .whitespaces).isEmpty {
                    errorMessage = "Display Name is required"
                    return
                }

                successMessage = "Account created (UI only)"
            }
            .disabled(email.isEmpty || password.isEmpty || displayName.isEmpty)
            .frame(maxWidth: .infinity, alignment: .center)
            .padding()
            .background(Color.green)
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
    RegisterView().preferredColorScheme(.dark)
}

