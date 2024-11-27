//
//  HorizontalList.swift
//  globoplay-desafio-tecnico
//
//  Created by Aline Escobar on 26/11/24.
//

import UIKit

class HorizontalList: UIView, UICollectionViewDataSource, UICollectionViewDelegate {
    
    // MARK: Propriedades
    weak var navigationDelegate: NavigateToDetailsDelegate?

    // MARK: - Elementos de UI
    lazy var headerView: UIView = {
        let headerView = HeaderView()
        headerView.translatesAutoresizingMaskIntoConstraints = false
        return headerView
    }()

    lazy var genreLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 150, height: 250)
        layout.sectionInset = UIEdgeInsets(top: 0, left: 5, bottom: 0, right: 5)
        layout.scrollDirection = .horizontal
        layout.minimumInteritemSpacing = 0.0
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(PosterCollectionViewCell.self, forCellWithReuseIdentifier: PosterCollectionViewCell.identifier)
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        return collectionView
    }()
    
    // MARK: - Inicializadores
    init() {
        super.init(frame: .zero)
        setup()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Funções
    func setup(genreText: String) {
        genreLabel.text = genreText
    }
    
    @objc func navigateToDetailsPage(){
        navigationDelegate?.navigateToDetailsPage()
    }
}

// MARK: - Extension para configurar UICollectionView
extension HorizontalList {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 2
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 5
    }
    
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PosterCollectionViewCell", for: indexPath) as? PosterCollectionViewCell else { return UICollectionViewCell() }
        cell.configurePoster(with: UIImage(named: "splash")!)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        navigateToDetailsPage()
        print(indexPath.row)
    }
}

// MARK: - Setup dos elementos da view configurada em viewcode
extension HorizontalList: ViewCodeConfig {
    func addSubviews() {
        addSubview(headerView)
        addSubview(genreLabel)
        addSubview(collectionView)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: topAnchor, constant: 0),
            headerView.heightAnchor.constraint(equalToConstant: 120),
            headerView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 0),
            headerView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: 0),

            genreLabel.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: 10),
            genreLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            genreLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),

            collectionView.topAnchor.constraint(equalTo: genreLabel.bottomAnchor, constant: 20),
            collectionView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            collectionView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            collectionView.heightAnchor.constraint(equalToConstant: 250)
        ])
    }

    func setupUI() {
        backgroundColor = .background
        genreLabel.textColor = .white
    }
}
