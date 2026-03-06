//
//  OnBoardingScreen1ViewModel.swift
//  SampleMovieApp
//
//  Created by Faheem Irfan on 05/03/2026.
//

import Foundation

final class OnBoardingScreen1ViewModel {
    var imgArr = ["img1", "img2", "img3", "img4"]
    var imgArr2 = ["img5", "img6", "img7", "img8"]
    
    func getImageCount() -> Int {
        return imgArr.count
    }
}
