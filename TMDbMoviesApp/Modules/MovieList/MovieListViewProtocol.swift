//
//  MovieListViewProtocol.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Protocolo que define a interface da View para o módulo de Listagem de Filmes
protocol MovieListViewProtocol: AnyObject {
    /// Atualiza a lista de filmes exibida
    func updateMovies(_ movies: [MovieEntity])
    
    /// Exibe um erro na tela
    func showError(message: String)
    
    /// Atualiza o estado de favorito de um filme específico
    func updateFavoriteStatus(movieId: Int, isFavorite: Bool)
}

