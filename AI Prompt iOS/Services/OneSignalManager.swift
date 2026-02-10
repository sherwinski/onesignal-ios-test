//
//  OneSignalManager.swift
//  AI Prompt iOS
//

import OneSignalFramework

/// Centralized wrapper for all OneSignal SDK interactions.
/// All OneSignal SDK calls should go through this manager.
final class OneSignalManager {
    static let shared = OneSignalManager()

    private init() {}

    /// Initialize the OneSignal SDK with the given App ID.
    /// Call this once at app launch (e.g. in the @main App's init()).
    func initialize(appId: String) {
        // Set log level for debugging (remove in production)
        OneSignal.Debug.setLogLevel(.LL_VERBOSE)
        // Initialize OneSignal
        OneSignal.initialize(appId, withLaunchOptions: nil)
    }

    /// Log in a user with an external ID.
    func login(externalId: String) {
        OneSignal.login(externalId)
    }

    /// Log out the current user.
    func logout() {
        OneSignal.logout()
    }

    /// Add an email address to the current user.
    func setEmail(_ email: String) {
        OneSignal.User.addEmail(email)
    }

    /// Add an SMS number to the current user.
    func setSmsNumber(_ number: String) {
        OneSignal.User.addSms(number)
    }

    /// Add a tag (key-value pair) to the current user.
    func setTag(key: String, value: String) {
        OneSignal.User.addTag(key: key, value: value)
    }

    /// Set the OneSignal SDK log level.
    func setLogLevel(_ level: ONE_S_LOG_LEVEL) {
        OneSignal.Debug.setLogLevel(level)
    }
}
