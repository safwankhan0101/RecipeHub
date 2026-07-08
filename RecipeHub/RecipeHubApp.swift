//
//  RecipeHubApp.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

//import SwiftUI
//import Firebase
//@main
//struct RecipeHubApp: App {
//  
//    var body: some Scene {
//
//        WindowGroup {
//
//            SplashView()
//
//        }
//
//    }
//}


import SwiftUI
import Firebase

@main
struct RecipeHubApp: App {

    init() {

        FirebaseApp.configure()

    }
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    var body: some Scene {

        WindowGroup {

            RootView()

        }

    }

}
class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {

    return true
  }
}
