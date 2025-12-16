//
//  EnvironmentManager.swift
//  SampleApp
//
//  Created by Peter Bidoshi on 4/9/25.
//

import Foundation
import os

struct EnvironmentManager {

    private static let logger = Logger(subsystem: Bundle.main.bundleIdentifier ?? EnvironmentManager.appName, category: #file)

    static let serverURL = EnvironmentManager.getEnv(key: "BACKEND_URL")
    static let appName = EnvironmentManager.getEnv(key: "APP_NAME")

    private static func getEnv(key: String) -> String {
        guard let path = Bundle.main.path(forResource: "Info", ofType: "plist"), let dict = NSDictionary(contentsOfFile: path) else {
            // This will crash the app and display the error message in the console
            fatalError("Info.plist file not found or could not be loaded")
        }

        guard let value = dict[key] as? String else {
            // This will crash if the specific key is missing or empty
            fatalError("Required key '\(key)' not found in Info.plist")
        }

        guard !value.isEmpty else {
            // This will crash if the specific key is empty
            fatalError("Required key '\(key)' is empty. Try looking at Supporting/Keys.xcconfig.")
        }

        return value
    }

    static func verifyKeyCompleteness() {
        let _ = serverURL
        let _ = appName

        logger.info("Environment Variables successfully loaded...")
    }

}
