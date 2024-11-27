//
//  MyListViewController.swift
//  globoplay-desafio-tecnico
//
//  Created by Aline Escobar on 27/11/24.
//

import UIKit

class MyListViewController: UIViewController {

    // MARK: - Elementos de UI
    lazy var myListView: MyListView = {
        let view = MyListView()
        return view
    }()
    
    // MARK: - Life Cycle
    override func loadView() {
        self.view = myListView
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationItem.title = "Minha lista"
        myListView.setup()
    }
}
