//
//  DetailsViewController.swift
//  globoplay-desafio-tecnico
//
//  Created by Aline Escobar on 25/11/24.
//

import UIKit

class DetailsViewController: UIViewController {
    
    // MARK: - Propriedades
    var coordinator : Coordinator?
    
    // MARK: - Elementos de UI
    private lazy var detailsView: DetailsView = {
        let detailsView = DetailsView()
        return detailsView
    }()

    // MARK: - Life Cycle da view
    override func loadView() {
        super.loadView()
        self.view = detailsView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        detailsView.setup()
    }
    
    // MARK: - Inicializadores
    init() {
        super.init (nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

