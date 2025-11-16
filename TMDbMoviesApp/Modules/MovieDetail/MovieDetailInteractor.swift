//
//  MovieDetailInteractor.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Interactor do módulo de Detalhes do Filme
/// Responsável pela lógica de negócio e comunicação com as camadas de rede e persistência
class MovieDetailInteractor: MovieDetailInteractorProtocol {
    
    // MARK: - Properties
    
    weak var presenter: MovieDetailInteractorOutputProtocol?
    private let apiClient: TMDbAPIClientProtocol
    private let favoritesStore: FavoritesStoreProtocol
    
    // MARK: - Initialization
    
    init(apiClient: TMDbAPIClientProtocol, favoritesStore: FavoritesStoreProtocol) {
        self.apiClient = apiClient
        self.favoritesStore = favoritesStore
    }
    
    // MARK: - MovieDetailInteractorProtocol
    
    func fetchMovieDetails(movieId: Int) {
        apiClient.getMovieDetails(movieId: movieId) { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success(let movieDetails):
                self.presenter?.didFetchMovieDetailsSuccess(movie: movieDetails)
            case .failure(let error):
                self.presenter?.didFetchMovieDetailsError(error: error)
            }
        }
    }
    
    func checkFavoriteStatus(movieId: Int) {
        favoritesStore.isFavorite(movieId: movieId) { [weak self] isFavorite in
            self?.presenter?.didCheckFavoriteStatus(isFavorite: isFavorite)
        }
    }
    
    func toggleFavorite(movie: MovieEntity) {
        if movie.isFavorite {
            favoritesStore.removeFavorite(movieId: movie.id) { [weak self] success in
                if success {
                    self?.presenter?.didToggleFavoriteSuccess(isFavorite: false)
                } else {
                    self?.presenter?.didToggleFavoriteError()
                }
            }
        } else {
            favoritesStore.saveFavorite(movie) { [weak self] success in
                if success {
                    self?.presenter?.didToggleFavoriteSuccess(isFavorite: true)
                } else {
                    self?.presenter?.didToggleFavoriteError()
                }
            }
        }
    }
}

