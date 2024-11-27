//
//  TabBarController.swift
//  globoplay-desafio-tecnico
//
//  Created by Aline Escobar on 27/11/24.
//

import UIKit

class TabBarController: UITabBarController {
    
    // MARK: - Propriedades
    weak var coordinator: Coordinator?

    // MARK: - Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewControllers()
    }
    
    // MARK: - Inicializadores
    init(){
        super.init (nibName: nil, bundle: nil)
        self.tabBar.backgroundColor = .background
        self.tabBar.tintColor = .white
        self.tabBar.unselectedItemTintColor = .gray
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Funções
    func setupViewControllers() {
        let firstVC = HomeViewController(viewModel: HomeViewModel())
        firstVC.horizontalList.navigationDelegate = self
        firstVC.tabBarItem.image = UIImage(systemName: "house")
        
        let secondVC = MyListViewController()
        secondVC.tabBarItem.image = UIImage(systemName: "star")
        
        viewControllers = [firstVC, secondVC]
    }
}

// MARK: - Extension para uso do delegate de navegação
extension TabBarController : NavigateToDetailsDelegate {
    func navigateToDetailsPage() {
        coordinator?.navigateToDetailsPage()
    }
}
