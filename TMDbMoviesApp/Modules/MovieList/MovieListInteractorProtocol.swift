//
//  MovieListInteractorProtocol.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Protocolo que define a interface do Interactor para o módulo de Listagem de Filmes
protocol MovieListInteractorProtocol: AnyObject {
    /// Verifica quais filmes são favoritos
    func checkFavoritesStatus(for movies: [MovieEntity])
    
    /// Alterna o estado de favorito de um filme
    func toggleFavorite(movie: MovieEntity)
}

/// Protocolo para o Presenter se comunicar com o Interactor
protocol MovieListInteractorOutputProtocol: AnyObject {
    /// Notifica que o status de favoritos foi atualizado
    func didUpdateFavoritesStatus(movies: [MovieEntity])
    
    /// Notifica que o favorito foi alternado com sucesso
    func didToggleFavoriteSuccess(movieId: Int, isFavorite: Bool)
    
    /// Notifica que houve erro ao alternar favorito
    func didToggleFavoriteError()
}

