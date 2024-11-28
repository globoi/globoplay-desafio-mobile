//
//  HeaderView.swift
//  globoplay-desafio-tecnico
//
//  Created by Aline Escobar on 27/11/24.
//

import UIKit

class HeaderView: UIView {
    
    // MARK: Elementos de UI
    lazy var headerIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleToFill
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(named: "icon-white")
        return imageView
    }()

    // MARK: - Inicializadores
    init() {
        super.init(frame: .zero)
        setup()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

// MARK: - Setup dos elementos da view configurada em viewcode
extension HeaderView: ViewCodeConfig {
    func addSubviews() {
        addSubview(headerIcon)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            headerIcon.centerXAnchor.constraint(equalTo: centerXAnchor),
            headerIcon.topAnchor.constraint(equalTo: topAnchor, constant: 50),
            headerIcon.heightAnchor.constraint(equalToConstant: 30),
            headerIcon.widthAnchor.constraint(equalToConstant: 100)
        ])
    }
    
    func setupUI() {
        backgroundColor = .black
    }
}
