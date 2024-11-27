//
//  ViewCodeConfig.swift
//  globoplay-desafio-tecnico
//
//  Created by Aline Escobar on 26/11/24.
//

import Foundation

protocol ViewCode {
    func addSubviews()
    func setupConstraints()
    func setupStyle()
}

extension ViewCode {
    func setup() {
        addSubviews()
        setupConstraints()
        setupStyle()
    }
}
