//
//  ViewController.swift
//  globoplay-desafio-tecnico
//
//  Created by Aline Escobar on 25/11/24.
//

import UIKit

class ViewController: UIViewController {
    
    private lazy var horizontalList: HorizontalList = {
        let view = HorizontalList()
//        view.delegate = self
        return view
    }()

    override func loadView() {
        super.loadView()
        self.view = horizontalList
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        horizontalList.setup(genreText: "Teste")
    }
}

extension ViewController: ViewDelegate {
    func didTapButton() {
        //todo add function
    }
}

