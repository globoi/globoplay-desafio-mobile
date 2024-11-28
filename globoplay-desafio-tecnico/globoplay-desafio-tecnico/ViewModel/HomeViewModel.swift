//
//  HomeViewModel.swift
//  globoplay-desafio-tecnico
//
//  Created by Aline Escobar on 27/11/24.
//

import Foundation

@MainActor
final class HomeViewModel: ObservableObject {
    
    var genres: Genres = Genres(genres: [])
    
    // TODO: Adequar as chamadas
}

extension HomeViewModel {
    func fetchGenres() {
        Task {
            genres = try await APICaller().getGenres()
        }
    }
}
