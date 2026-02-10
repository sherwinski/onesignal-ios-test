//
//  ContentView.swift
//  AI Prompt iOS
//
//  Created by Sherwin Heydarbeygi on 2/9/26.
//

import SwiftUI

struct ContentView: View {
    @State private var showWelcomeAlert = true
    @State private var email = ""
    @State private var showSuccessAlert = false

    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
        .alert("OneSignal Integration Complete!", isPresented: $showWelcomeAlert) {
            TextField("Email Address", text: $email)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
            Button("Add Email") {
                OneSignalManager.shared.setEmail(email)
                showSuccessAlert = true
            }
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("Enter your email address below.")
        }
        .alert("Success", isPresented: $showSuccessAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Your email has been added.")
        }
    }
}

#Preview {
    ContentView()
}
