//
//  SecurityManager.swift
//  SampleMovieApp
//
//  Created by Faheem Irfan on 21/02/2026.
//

import Foundation
import Security
import KeychainAccess

public class SecurityManager {
    
    public static func savePassword(password: String, account: String) {
        let keychain = Keychain(service: "com.sample.movieapp")
        do {
            try keychain.set(password, key: account)
        }
        catch {
            print("failed to save password")
        }
    }
    
    public static func getPassword(account: String) -> String? {
        let keychain = Keychain(service: "com.sample.movieapp")
        guard let password = try? keychain.get(account) else { return nil }
        return password
    }
}
