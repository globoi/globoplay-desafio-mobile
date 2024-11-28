//
//  NetworkService.swift
//  globoplay-desafio-tecnico
//
//  Created by Aline Escobar on 27/11/24.
//

import Foundation
import UIKit

struct APIConstants {
    static let getMovieGenresURL = "https://api.themoviedb.org/3/genre/movie/list"
    static let getMoviesURL = "https://api.themoviedb.org/3/discover/movie"
    static let bearer = "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJmOTZmNzI4ZWExZGZiZjZmNDE3YWExNzA0MzYwNGI0NiIsIm5iZiI6MTczMjQ1NjEyMS4wMjgxMjMsInN1YiI6IjYwZGUwNmQwZDBiNDM0MDA1ZWQwYWRhYiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.ZcWLVX2TibzwjrOlQ6Ji3t7Pm9H0c3yHY-qvZhuoSRI"
}

class APICaller {
    static let shared = APICaller()

    func getGenres() async throws -> Genres {
        
        let url = URL(string: APIConstants.getMovieGenresURL)!
        var components = URLComponents(url: url, resolvingAgainstBaseURL: true)!
        let queryItems: [URLQueryItem] = [
            URLQueryItem(name: "language", value: "en"),
        ]
        components.queryItems = components.queryItems.map { $0 + queryItems } ?? queryItems
        var request = URLRequest(url: components.url!)
        request.httpMethod = "GET"
        request.timeoutInterval = 10
        request.allHTTPHeaderFields = [
            "accept": "application/json",
            "Authorization": APIConstants.bearer
            ]
        let (data, _) = try await URLSession.shared.data(for: request)
        let genres = try JSONDecoder().decode(Genres.self, from: data)
        return genres
    }
    
    func getMoviesByGenre(with genre: String) async throws -> Movies {
        let url = URL(string: APIConstants.getMoviesURL)!
        
        var components = URLComponents(url: url, resolvingAgainstBaseURL: true)!
        let queryItems: [URLQueryItem] = [
          URLQueryItem(name: "include_adult", value: "false"),
          URLQueryItem(name: "include_video", value: "false"),
          URLQueryItem(name: "language", value: "en-US"),
          URLQueryItem(name: "page", value: "1"),
          URLQueryItem(name: "sort_by", value: "popularity.desc"),
          URLQueryItem(name: "with_genres", value: "\(genre)")
        ]
        components.queryItems = components.queryItems.map { $0 + queryItems } ?? queryItems

        var request = URLRequest(url: components.url!)
        request.httpMethod = "GET"
        request.timeoutInterval = 10
        request.allHTTPHeaderFields = [
          "accept": "application/json",
          "Authorization": APIConstants.bearer
        ]

        let (data, _) = try await URLSession.shared.data(for: request)
        let movies = try JSONDecoder().decode(Movies.self, from: data)
        return movies
    }
}
