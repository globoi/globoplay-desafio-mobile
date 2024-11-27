//
//  Coordinator.swift
//  globoplay-desafio-tecnico
//
//  Created by Aline Escobar on 27/11/24.
//

import Foundation
import UIKit

class Coordinator {
    private var navigationController: UINavigationController
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() -> UIViewController {
        let tabBarController = TabBarController()
        tabBarController.coordinator = self
        navigationController = UINavigationController(rootViewController: tabBarController)
        return navigationController
    }
}

// MARK: - Navegação
extension Coordinator: NavigateToDetailsDelegate {
    func navigateToDetailsPage() {
        let detailsViewController = DetailsViewController()
        detailsViewController.coordinator = self
        navigationController.pushViewController(detailsViewController, animated: true)
    }
}
