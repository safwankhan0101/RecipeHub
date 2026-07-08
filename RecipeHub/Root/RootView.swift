//
//  RootView.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct RootView: View {

    @State private var showSignInView = false

    var body: some View {

        Group {

            if showSignInView {

                NavigationStack {

                    AuthenticationView(
                        showSignInView: $showSignInView
                    )

                }

            } else {

                MainTabView(
                    showSignInView: $showSignInView
                )

            }

        }
        .onAppear {

            checkAuthentication()

        }

    }

    private func checkAuthentication() {

        let user = AuthenticationManager.shared.getCurrentUser()

        showSignInView = (user == nil)

    }

}

#Preview {
    RootView()
}
