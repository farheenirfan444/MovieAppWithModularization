//
//  UserPersistanceManager.swift
//  SampleMovieApp
//
//  Created by Faheem Irfan on 28/02/2026.
//

import Foundation
import CoreData
import UIKit

@MainActor
public final class UserPreferenceManager {
    
    static let shared = UserPreferenceManager()
    private init() {}
    
    private let preferenceKey = "userPreferences"
    private let defaults = UserDefaults.standard
    
    public func savePreferences(_ genres: [String]){
        defaults.set(genres, forKey: preferenceKey)
    }
    public func fetchPreferences() -> [String]? {
        return defaults.stringArray(forKey: preferenceKey)
    }
}

