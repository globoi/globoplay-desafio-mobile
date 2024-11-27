//
//  NetworkService.swift
//  globoplay-desafio-tecnico
//
//  Created by Aline Escobar on 27/11/24.
//

import Foundation

import Foundation

class NetworkService {
    let url = URL(string: "https://api.themoviedb.org/3/genre/movie/list")!
    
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
      "Authorization": "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJmOTZmNzI4ZWExZGZiZjZmNDE3YWExNzA0MzYwNGI0NiIsIm5iZiI6MTczMjQ1NjEyMS4wMjgxMjMsInN1YiI6IjYwZGUwNmQwZDBiNDM0MDA1ZWQwYWRhYiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.ZcWLVX2TibzwjrOlQ6Ji3t7Pm9H0c3yHY-qvZhuoSRI"
    ]

    let (data, _) = try await URLSession.shared.data(for: request)
    print(String(decoding: data, as: UTF8.self))

}
