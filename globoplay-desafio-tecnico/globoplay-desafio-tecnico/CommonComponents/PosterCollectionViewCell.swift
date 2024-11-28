//
//  PosterCollectionViewCell.swift
//  globoplay-desafio-tecnico
//
//  Created by Aline Escobar on 26/11/24.
//

import UIKit

class PosterCollectionViewCell: UICollectionViewCell {

    // MARK: - Constante
    static let identifier = "PosterCollectionViewCell"
    
    // MARK: - Elementos de UI
    private let posterImageView: UIImageView = {
       let imageView = UIImageView()
        imageView.contentMode = .scaleToFill
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        return imageView
    }()
    
    // MARK: - Configurações de UI
    override func layoutSubviews() {
        super.layoutSubviews()
        setup()
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        self.posterImageView.image = nil
    }

    // MARK: - Funções
    func configurePoster(with image: UIImage) {
        posterImageView.image = image
    }
}

// MARK: - Setup dos elementos da view configurada em viewcode
extension PosterCollectionViewCell: ViewCodeConfig {
    func addSubviews() {
        addSubview(posterImageView)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            posterImageView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 0),
            posterImageView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: 0),
            posterImageView.topAnchor.constraint(equalTo: topAnchor, constant: 0),
            posterImageView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: 0),
            posterImageView.heightAnchor.constraint(equalToConstant: 250),
            posterImageView.widthAnchor.constraint(equalToConstant: 150)
            ])
    }
    
    func setupUI() {
        backgroundColor = .clear
    }
}
