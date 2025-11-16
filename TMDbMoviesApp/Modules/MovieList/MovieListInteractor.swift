//
//  MovieListInteractor.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Interactor do módulo de Listagem de Filmes
/// Responsável pela lógica de negócio e comunicação com a camada de persistência
class MovieListInteractor: MovieListInteractorProtocol {
    
    // MARK: - Properties
    
    weak var presenter: MovieListInteractorOutputProtocol?
    private let favoritesStore: FavoritesStoreProtocol
    
    // MARK: - Initialization
    
    init(favoritesStore: FavoritesStoreProtocol) {
        self.favoritesStore = favoritesStore
    }
    
    // MARK: - MovieListInteractorProtocol
    
    func checkFavoritesStatus(for movies: [MovieEntity]) {
        // Cria um grupo de dispatch para verificar todos os favoritos em paralelo
        let group = DispatchGroup()
        var updatedMovies = movies
        
        for (index, movie) in movies.enumerated() {
            group.enter()
            favoritesStore.isFavorite(movieId: movie.id) { [weak self] isFavorite in
                updatedMovies[index].isFavorite = isFavorite
                group.leave()
            }
        }
        
        group.notify(queue: .main) { [weak self] in
            self?.presenter?.didUpdateFavoritesStatus(movies: updatedMovies)
        }
    }
    
    func toggleFavorite(movie: MovieEntity) {
        if movie.isFavorite {
            favoritesStore.removeFavorite(movieId: movie.id) { [weak self] success in
                if success {
                    self?.presenter?.didToggleFavoriteSuccess(movieId: movie.id, isFavorite: false)
                } else {
                    self?.presenter?.didToggleFavoriteError()
                }
            }
        } else {
            favoritesStore.saveFavorite(movie) { [weak self] success in
                if success {
                    self?.presenter?.didToggleFavoriteSuccess(movieId: movie.id, isFavorite: true)
                } else {
                    self?.presenter?.didToggleFavoriteError()
                }
            }
        }
    }
}

