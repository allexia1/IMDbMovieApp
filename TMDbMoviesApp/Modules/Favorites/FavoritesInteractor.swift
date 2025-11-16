//
//  FavoritesInteractor.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Interactor do módulo de Favoritos
/// Responsável pela lógica de negócio e comunicação com a camada de persistência
class FavoritesInteractor: FavoritesInteractorProtocol {
    
    // MARK: - Properties
    
    weak var presenter: FavoritesInteractorOutputProtocol?
    private let favoritesStore: FavoritesStoreProtocol
    
    // MARK: - Initialization
    
    init(favoritesStore: FavoritesStoreProtocol) {
        self.favoritesStore = favoritesStore
    }
    
    // MARK: - FavoritesInteractorProtocol
    
    func loadFavorites() {
        favoritesStore.getAllFavorites { [weak self] movies in
            if movies.isEmpty {
                self?.presenter?.didLoadFavoritesSuccess(movies: [])
            } else {
                self?.presenter?.didLoadFavoritesSuccess(movies: movies)
            }
        }
    }
    
    func removeFavorite(movieId: Int) {
        favoritesStore.removeFavorite(movieId: movieId) { [weak self] success in
            if success {
                self?.presenter?.didRemoveFavoriteSuccess()
            } else {
                self?.presenter?.didRemoveFavoriteError()
            }
        }
    }
}

