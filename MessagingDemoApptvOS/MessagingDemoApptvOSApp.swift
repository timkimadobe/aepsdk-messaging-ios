//
//  MessagingDemoApptvOSApp.swift
//  MessagingDemoApptvOS
//
//  Created by Tim Kim on 12/17/24.
//

import SwiftUI
import AEPCore
//import AEPAssurance

@main
struct MessagingDemoApptvOSApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            HomeView()
                .onOpenURL{ url in
//                    Assurance.startSession(url: url)
                }
        }
        .onChange(of: scenePhase) { phase in
            switch phase {
                case .background:
                    print("Scene phase changed to background.")
                    MobileCore.lifecyclePause()
                case .active:
                    print("Scene phase changed to active.")
                    MobileCore.lifecycleStart(additionalContextData: nil)
                case .inactive:
                    print("Scene phase changed to inactive.")
                @unknown default:
                    print("Unknown scene phase.")
            }
        }
    }
}
