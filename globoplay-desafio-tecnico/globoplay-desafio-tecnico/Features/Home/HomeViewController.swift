//
//  ViewController.swift
//  globoplay-desafio-tecnico
//
//  Created by Aline Escobar on 25/11/24.
//

import UIKit

protocol NavigateToDetailsDelegate: AnyObject {
    func navigateToDetailsPage()
}

class HomeViewController: UIViewController {
    
    var viewModel: HomeViewModel?
    
    lazy var horizontalList: HorizontalList = {
        let view = HorizontalList()
        return view
    }()

    override func loadView() {
        super.loadView()
        self.view = horizontalList
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        Task {
            do {
                let genres = try await APICaller().getGenres()
                genres.genres.forEach { genre in
                    self.horizontalList.setup(genreText: genre.name)
                }
            } catch {
                print(error)
            }
        }
    }
    
    init(viewModel: HomeViewModel) {
        super.init(nibName: nil, bundle: nil)
        self.viewModel = viewModel
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
