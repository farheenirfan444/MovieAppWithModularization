//
//  MovieDetailViewController.swift
//  SampleMovieApp
//
//  Created by Faheem Irfan on 22/02/2026.
//

import UIKit
import CoreUtilities
import CustomUI

public class MovieDetailViewController: UIViewController, CoordinatorBoard {
    //MARK: IBOutlets
    @IBOutlet public weak var posterImageView: UIImageView!
    @IBOutlet public weak var titleLabel: UILabel!
    @IBOutlet public weak var genresLabel: UILabel!
    @IBOutlet public weak var languagesLabel: UILabel!
    @IBOutlet public weak var storyTextView: UITextView!
    @IBOutlet public weak var censorRatingLabel: UILabel!
    @IBOutlet public weak var durationLabel: UILabel!
    @IBOutlet public weak var releaseDateLabel: UILabel!
    @IBOutlet public weak var castImage1: UIImageView!
    @IBOutlet public weak var castImage2: UIImageView!
    @IBOutlet public weak var castImage3: UIImageView!
    @IBOutlet public weak var castImage4: UIImageView!
    @IBOutlet public weak var bookButton: CustomButton!
    
    //MARK: Variables
    var viewModel: MovieDetailViewModel!
    
    
    public override func viewDidLoad() {
        super.viewDidLoad()
        
        bindViewModel()
        setUpBookButton()
        
        viewModel.fetchMovieDetail()
        viewModel.fetchCast()
    }
    
    private func bindViewModel() {
        viewModel.onMovieDetailUpdated = { [weak self] in
            self?.populateData()
        }
        viewModel.onCastUpdated = { [weak self] in
           self?.showCastImages()
        }
    }
    private func populateData() {
        guard let movie = viewModel.movieDetails else { return }
        titleLabel.text = movie.title
        storyTextView.text = movie.overview
        releaseDateLabel.text = movie.releaseDate
        durationLabel.text = "\(movie.runtime!) min"
        censorRatingLabel.text = "PG-13"
        let imagePath = movie.posterPath
        let imageURL = viewModel.imageBaseUrl + (imagePath ?? "")
        posterImageView.loadImage(from: imageURL)
        genresLabel.text = movie.genres.map{ $0.name }.joined(separator: ", ")
    }
    
    private func setUpBookButton() {
        let buttonViewModel = CustomButtonViewModel(title: "Book")
        bookButton.customViewModel = buttonViewModel
    }
    
    private func showCastImages() {
        let imageViews = [castImage1, castImage2, castImage3, castImage4]
        for (index, imageView) in imageViews.enumerated() {
            if index < viewModel.cast.count,
               let profilePath = viewModel.cast[index].profilePath {
                let imageURL = viewModel.imageBaseUrl + profilePath
                imageView?.loadImage(from: imageURL)
            } else {
                imageView?.image = UIImage(systemName: "person.circle")
            }
        }
    }
}
