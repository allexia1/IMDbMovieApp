//
//  FavoritesStoreProtocol.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Protocolo para gerenciamento de filmes favoritos
/// Permite injeção de dependência e facilita testes
protocol FavoritesStoreProtocol {
    /// Salva um filme como favorito
    func saveFavorite(_ movie: MovieEntity, completion: @escaping (Bool) -> Void)
    
    /// Remove um filme dos favoritos
    func removeFavorite(movieId: Int, completion: @escaping (Bool) -> Void)
    
    /// Verifica se um filme é favorito
    func isFavorite(movieId: Int, completion: @escaping (Bool) -> Void)
    
    /// Retorna todos os filmes favoritos
    func getAllFavorites(completion: @escaping ([MovieEntity]) -> Void)
    
    /// Retorna um filme favorito específico
    func getFavorite(movieId: Int, completion: @escaping (MovieEntity?) -> Void)
}

