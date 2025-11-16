//
//  FavoritesInteractorProtocol.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Protocolo que define a interface do Interactor para o módulo de Favoritos
protocol FavoritesInteractorProtocol: AnyObject {
    /// Carrega todos os filmes favoritos
    func loadFavorites()
    
    /// Remove um filme dos favoritos
    func removeFavorite(movieId: Int)
}

/// Protocolo para o Presenter se comunicar com o Interactor
protocol FavoritesInteractorOutputProtocol: AnyObject {
    /// Notifica que os favoritos foram carregados com sucesso
    func didLoadFavoritesSuccess(movies: [MovieEntity])
    
    /// Notifica que houve erro ao carregar favoritos
    func didLoadFavoritesError()
    
    /// Notifica que o favorito foi removido com sucesso
    func didRemoveFavoriteSuccess()
    
    /// Notifica que houve erro ao remover favorito
    func didRemoveFavoriteError()
}

