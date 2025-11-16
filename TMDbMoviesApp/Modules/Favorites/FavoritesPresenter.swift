//
//  FavoritesPresenter.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Protocolo que define a interface do Presenter para o módulo de Favoritos
protocol FavoritesPresenterProtocol: AnyObject {
    /// Chamado quando a view é carregada
    func viewDidLoad()
    
    /// Chamado quando a view aparece
    func viewWillAppear()
    
    /// Chamado quando um filme é selecionado
    func didSelectMovie(at index: Int)
    
    /// Chamado quando o usuário remove um filme dos favoritos
    func didRemoveFavorite(at index: Int)
}

/// Presenter do módulo de Favoritos
/// Coordena a comunicação entre View, Interactor e Router
class FavoritesPresenter: FavoritesPresenterProtocol {
    
    // MARK: - Properties
    
    weak var view: FavoritesViewProtocol?
    var interactor: FavoritesInteractorProtocol?
    var router: FavoritesRouterProtocol?
    
    private var movies: [MovieEntity] = []
    
    // MARK: - FavoritesPresenterProtocol
    
    func viewDidLoad() {
        interactor?.loadFavorites()
    }
    
    func viewWillAppear() {
        // Recarrega favoritos quando a tela aparece (para refletir mudanças de outras telas)
        interactor?.loadFavorites()
    }
    
    func didSelectMovie(at index: Int) {
        guard index >= 0 && index < movies.count else { return }
        let movie = movies[index]
        router?.navigateToMovieDetail(movieId: movie.id)
    }
    
    func didRemoveFavorite(at index: Int) {
        guard index >= 0 && index < movies.count else { return }
        let movie = movies[index]
        interactor?.removeFavorite(movieId: movie.id)
    }
}

// MARK: - FavoritesInteractorOutputProtocol

extension FavoritesPresenter: FavoritesInteractorOutputProtocol {
    func didLoadFavoritesSuccess(movies: [MovieEntity]) {
        self.movies = movies
        
        if movies.isEmpty {
            view?.showEmptyState()
        } else {
            view?.updateFavorites(movies)
        }
    }
    
    func didLoadFavoritesError() {
        view?.showError(message: "Erro ao carregar favoritos. Tente novamente.")
    }
    
    func didRemoveFavoriteSuccess() {
        // Recarrega a lista após remover
        interactor?.loadFavorites()
    }
    
    func didRemoveFavoriteError() {
        view?.showError(message: "Erro ao remover favorito. Tente novamente.")
    }
}

