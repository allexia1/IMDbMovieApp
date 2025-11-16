//
//  FavoritesViewProtocol.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Protocolo que define a interface da View para o módulo de Favoritos
protocol FavoritesViewProtocol: AnyObject {
    /// Atualiza a lista de filmes favoritos exibida
    func updateFavorites(_ movies: [MovieEntity])
    
    /// Exibe um erro na tela
    func showError(message: String)
    
    /// Exibe mensagem quando não há favoritos
    func showEmptyState()
}

