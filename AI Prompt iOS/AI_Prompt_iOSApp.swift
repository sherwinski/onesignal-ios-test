//
//  AI_Prompt_iOSApp.swift
//  AI Prompt iOS
//
//  Created by Sherwin Heydarbeygi on 2/9/26.
//

import SwiftUI

@main
struct AI_Prompt_iOSApp: App {
    init() {
        OneSignalManager.shared.initialize(appId: "1db1662c-7609-4a90-b0ad-15b45407d628")
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
