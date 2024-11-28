//
//  ViewCodeConfig.swift
//  globoplay-desafio-tecnico
//
//  Created by Aline Escobar on 26/11/24.
//

import Foundation

protocol ViewCodeConfig {
    func addSubviews()
    func setupConstraints()
    func setupUI()
}

extension ViewCodeConfig {
    func setup() {
        addSubviews()
        setupConstraints()
        setupUI()
    }
}
