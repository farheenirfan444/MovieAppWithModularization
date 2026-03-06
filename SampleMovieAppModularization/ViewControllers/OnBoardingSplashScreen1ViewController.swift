//
//  OnBoardingSplashScreen1ViewController.swift
//  SampleMovieApp
//
//  Created by Faheem Irfan on 19/02/2026.
//

import UIKit

class OnBoardingScreen1ViewController: UIViewController, CoordinatorBoard, UICollectionViewDelegate, UICollectionViewDataSource {
    
  //MARK: IBOutlets
    @IBOutlet weak var nextButton: CustomButton!
    @IBOutlet weak var imageCollectionView: UICollectionView!
    @IBOutlet weak var imageCollectionView2: UICollectionView!
    
    //MARK: Variables
    weak var mainCoordinator: MainCoordinator?
    var viewModel = OnBoardingScreen1ViewModel()
    
    //MARK: Lifecycle Functions
    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationItem.hidesBackButton = true
        
        imageCollectionView.delegate = self
        imageCollectionView.dataSource = self
        imageCollectionView2.delegate = self
        imageCollectionView2.dataSource = self
        
        setUpNextButton()
       
    }
    private func setUpNextButton() {
        nextButton.onTap = {
            self.mainCoordinator?.goToOnBoardingScreen2()
        }
    }
    
    
    //MARK: Helper Functions
    
    @IBAction func skipButtonTapped(_ sender: Any) {
        mainCoordinator?.skipButtonTapped()
    }
}

extension OnBoardingScreen1ViewController: UICollectionViewDelegateFlowLayout {
    @objc func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
            return viewModel.getImageCount()
    }
   // cell for item at
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MovieCell", for: indexPath) as! MovieCellCollectionViewCell
        
        if collectionView == imageCollectionView {
            let imageName = viewModel.imgArr[indexPath.item]
            cell.imageView.image = UIImage(named: imageName)
        } else {
            let imageName = viewModel.imgArr2[indexPath.item]
            cell.imageView.image = UIImage(named: imageName)
        }

        return cell
    }
}
