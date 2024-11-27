//
//  DetailsView.swift
//  globoplay-desafio-tecnico
//
//  Created by Aline Escobar on 27/11/24.
//

import UIKit

class DetailsView: UIView {

    // MARK: - Elementos de UI
    lazy var posterImageView: UIImageView = {
       let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(named: "splash")
        return imageView
    }()
    
    lazy var mediaTitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        
        return label
    }()
    
    lazy var descriptionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        
        return label
    }()
    
    lazy var playButton: UIButton = {
       let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitleColor(.white, for: .normal)
        button.addTarget(self, action: #selector(playAction), for: .touchUpInside)
        button.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return button
    }()
    
    lazy var addToMyListButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitleColor(.white, for: .normal)
        button.addTarget(self, action: #selector(addToMyListAction), for: .touchUpInside)
        button.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return button
    }()
    
    lazy var buttonsStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        stackView.alignment = .center
        stackView.spacing = 8
        stackView.addArrangedSubview(playButton)
        stackView.addArrangedSubview(addToMyListButton)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        return stackView
    }()
    
    lazy var segmentedControl: UISegmentedControl = {
        let segmentedControl = UISegmentedControl(items: ["Assista também", "Detalhes"])
        segmentedControl.translatesAutoresizingMaskIntoConstraints = false
        return segmentedControl
    }()
    
    // TODO: - Adicionar as telas que faltam para "Assita também" e "Detalhes"
    
    // MARK: - Inicializadores
    init() {
        super.init(frame: .zero)
        setup()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Funções
    
    @objc
    private func playAction() {
        print("play button pressed")
    }
    
    @objc
    private func addToMyListAction() {
        print("add movie to my list button pressed")
    }

}

// MARK: - Setup dos elementos da view configurada em viewcode
extension DetailsView: ViewCodeConfig {
    func addSubviews() {
        addSubview(posterImageView)
        addSubview(mediaTitleLabel)
        addSubview(descriptionLabel)
        addSubview(buttonsStackView)
        addSubview(segmentedControl)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            posterImageView.topAnchor.constraint(equalTo: topAnchor, constant: 100),
            posterImageView.centerXAnchor.constraint(equalTo: centerXAnchor),
            posterImageView.heightAnchor.constraint(equalToConstant: 250),
            posterImageView.widthAnchor.constraint(equalToConstant: 150),
            
            mediaTitleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            mediaTitleLabel.topAnchor.constraint(equalTo: posterImageView.bottomAnchor, constant: 12),

            descriptionLabel.topAnchor.constraint(equalTo: mediaTitleLabel.bottomAnchor, constant: 8),
            descriptionLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            descriptionLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),

            buttonsStackView.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 30),
            buttonsStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            buttonsStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),

            segmentedControl.topAnchor.constraint(equalTo: buttonsStackView.bottomAnchor, constant: 40),
            segmentedControl.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            segmentedControl.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
        ])
    }
    
    func setupUI() {
        backgroundColor = .background
        
        mediaTitleLabel.textColor = .white
        mediaTitleLabel.font = .boldSystemFont(ofSize: .init(18))
        mediaTitleLabel.text = "Orgulho e Paixão"
        
        descriptionLabel.textColor = .white
        descriptionLabel.numberOfLines = 0
        descriptionLabel.text = "Orgulho e Paixão tem seus personagens livremente inspirados no universo da escritora inglesa Jane Austen. É uma história romântica."
        
        playButton.setTitle("Assista", for: .normal)
        playButton.layer.borderColor = .init(red: 255.0, green: 255.0, blue: 255.0, alpha: 1)
        playButton.layer.borderWidth = 1
        playButton.layer.cornerRadius = 5
        playButton.setImage(UIImage(systemName: "play.fill"), for: .normal)
        playButton.tintColor = .white
        playButton.imageEdgeInsets = UIEdgeInsets(top: 0, left: -10, bottom: 0, right: 0)
        
        addToMyListButton.setTitle("Minha lista", for: .normal)
        addToMyListButton.layer.borderColor = .init(red: 255.0, green: 255.0, blue: 255.0, alpha: 1)
        addToMyListButton.layer.borderWidth = 1
        addToMyListButton.layer.cornerRadius = 5
        addToMyListButton.setImage(UIImage(systemName: "star.fill"), for: .normal)
        addToMyListButton.tintColor = .white
        addToMyListButton.imageEdgeInsets = UIEdgeInsets(top: 0, left: -10, bottom: 0, right: 0)

        segmentedControl.backgroundColor = .gray
        segmentedControl.tintColor = .black
        segmentedControl.selectedSegmentIndex = 0
    }
}
