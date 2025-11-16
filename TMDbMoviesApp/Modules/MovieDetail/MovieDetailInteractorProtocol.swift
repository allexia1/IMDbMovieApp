//
//  MovieDetailInteractorProtocol.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Protocolo que define a interface do Interactor para o módulo de Detalhes do Filme
protocol MovieDetailInteractorProtocol: AnyObject {
    /// Busca os detalhes de um filme
    func fetchMovieDetails(movieId: Int)
    
    /// Verifica se o filme é favorito
    func checkFavoriteStatus(movieId: Int)
    
    /// Alterna o estado de favorito do filme
    func toggleFavorite(movie: MovieEntity)
}

/// Protocolo para o Presenter se comunicar com o Interactor
protocol MovieDetailInteractorOutputProtocol: AnyObject {
    /// Notifica que os detalhes foram carregados com sucesso
    func didFetchMovieDetailsSuccess(movie: MovieDetails)
    
    /// Notifica que houve erro ao carregar os detalhes
    func didFetchMovieDetailsError(error: TMDbAPIError)
    
    /// Notifica o status de favorito
    func didCheckFavoriteStatus(isFavorite: Bool)
    
    /// Notifica que o favorito foi alternado com sucesso
    func didToggleFavoriteSuccess(isFavorite: Bool)
    
    /// Notifica que houve erro ao alternar favorito
    func didToggleFavoriteError()
}

