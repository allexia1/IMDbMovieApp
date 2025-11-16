//
//  Movie.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

// MARK: - Movie (Modelo de resposta da API para listagem)
struct Movie: Codable {
    let id: Int
    let title: String
    let originalTitle: String
    let overview: String?
    let releaseDate: String?
    let posterPath: String?
    let backdropPath: String?
    let voteAverage: Double
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case originalTitle = "original_title"
        case overview
        case releaseDate = "release_date"
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case voteAverage = "vote_average"
    }
}

// MARK: - MovieDetails (Modelo de resposta da API para detalhes)
struct MovieDetails: Codable {
    let id: Int
    let title: String
    let originalTitle: String
    let overview: String?
    let releaseDate: String?
    let posterPath: String?
    let backdropPath: String?
    let voteAverage: Double
    let budget: Int
    let revenue: Int
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case originalTitle = "original_title"
        case overview
        case releaseDate = "release_date"
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case voteAverage = "vote_average"
        case budget
        case revenue
    }
}

// MARK: - MovieSearchResponse (Resposta da API de busca)
struct MovieSearchResponse: Codable {
    let page: Int
    let results: [Movie]
    let totalPages: Int
    let totalResults: Int
    
    enum CodingKeys: String, CodingKey {
        case page
        case results
        case totalPages = "total_pages"
        case totalResults = "total_results"
    }
}

// MARK: - MovieEntity (Entidade de domínio usada nas camadas de apresentação)
struct MovieEntity {
    let id: Int
    let title: String
    let originalTitle: String
    let overview: String?
    let releaseDate: String?
    let posterPath: String?
    let backdropPath: String?
    let voteAverage: Double
    let budget: Int?
    let revenue: Int?
    var isFavorite: Bool = false
    
    // Converte Movie para MovieEntity
    init(from movie: Movie) {
        self.id = movie.id
        self.title = movie.title
        self.originalTitle = movie.originalTitle
        self.overview = movie.overview
        self.releaseDate = movie.releaseDate
        self.posterPath = movie.posterPath
        self.backdropPath = movie.backdropPath
        self.voteAverage = movie.voteAverage
        self.budget = nil
        self.revenue = nil
    }
    
    // Converte MovieDetails para MovieEntity
    init(from details: MovieDetails) {
        self.id = details.id
        self.title = details.title
        self.originalTitle = details.originalTitle
        self.overview = details.overview
        self.releaseDate = details.releaseDate
        self.posterPath = details.posterPath
        self.backdropPath = details.backdropPath
        self.voteAverage = details.voteAverage
        self.budget = details.budget
        self.revenue = details.revenue
    }
    
    // Inicializador completo
    init(id: Int, title: String, originalTitle: String, overview: String?, releaseDate: String?, posterPath: String?, backdropPath: String?, voteAverage: Double, budget: Int?, revenue: Int?, isFavorite: Bool = false) {
        self.id = id
        self.title = title
        self.originalTitle = originalTitle
        self.overview = overview
        self.releaseDate = releaseDate
        self.posterPath = posterPath
        self.backdropPath = backdropPath
        self.voteAverage = voteAverage
        self.budget = budget
        self.revenue = revenue
        self.isFavorite = isFavorite
    }
}

