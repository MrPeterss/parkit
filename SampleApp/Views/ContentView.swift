//
//  ContentView.swift
//  sample-app
//
//  Created by Peter Bidoshi on 4/18/25.
//

import SwiftUI
import GoogleSignIn

struct ContentView: View {
    var body: some View {
        VStack {
            Button("Sign in with Google") {
                Task {
                    do {
                        try await AuthManager.shared.signIn()
                    } catch {
                        AuthManager.shared.logger.error("Failed to sign in with Google: \(error)")
                    }
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
