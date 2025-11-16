//
//  TMDbAPIClientProtocol.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

// MARK: - Erros de API
enum TMDbAPIError: Error {
    case invalidURL
    case invalidResponse
    case httpError(statusCode: Int)
    case decodingError(Error)
    case networkError(Error)
    case apiKeyMissing
}

// MARK: - Protocolo do Cliente de API
protocol TMDbAPIClientProtocol {
    /// Busca filmes pelo nome
    /// - Parameters:
    ///   - query: Termo de busca
    ///   - completion: Callback com resultado (sucesso ou erro)
    func searchMovies(query: String, completion: @escaping (Result<[Movie], TMDbAPIError>) -> Void)
    
    /// Obtém detalhes de um filme específico
    /// - Parameters:
    ///   - movieId: ID do filme
    ///   - completion: Callback com resultado (sucesso ou erro)
    func getMovieDetails(movieId: Int, completion: @escaping (Result<MovieDetails, TMDbAPIError>) -> Void)
}

