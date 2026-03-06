//
//  SignUpViewModel.swift
//  SampleMovieApp
//
//  Created by Faheem Irfan on 26/02/2026.
//

import Foundation
import CoreUtilities

final class SignUpViewModel {
    
    var userViewModel = UserViewModel()
    
    func signUp(email: String?, password: String?) -> Result {
        guard let email = email, !email.isEmpty, email.isValidEmail,
              let password = password, !password.isEmpty, password.isValidPassword
        else {
            return Result(
                success: false,
                message: "Credentials are not valid. Check your email and password. "
            )
        }
        if userViewModel.emailExists(email: email) {
            return Result(
                success: false,
                message: "Email already exists. Use different mail."
            )
        }
        return Result(success: true, message: "")
    }
}
