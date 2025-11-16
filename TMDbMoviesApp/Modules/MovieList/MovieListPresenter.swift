//
//  MovieListPresenter.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Protocolo que define a interface do Presenter para o módulo de Listagem de Filmes
protocol MovieListPresenterProtocol: AnyObject {
    /// Chamado quando a view é carregada
    func viewDidLoad()
    
    /// Chamado quando um filme é selecionado
    func didSelectMovie(at index: Int)
    
    /// Chamado quando o usuário toca no botão de favoritar de um filme
    func didTapFavoriteButton(at index: Int)
}

/// Presenter do módulo de Listagem de Filmes
/// Coordena a comunicação entre View, Interactor e Router
class MovieListPresenter: MovieListPresenterProtocol {
    
    // MARK: - Properties
    
    weak var view: MovieListViewProtocol?
    var interactor: MovieListInteractorProtocol?
    var router: MovieListRouterProtocol?
    
    private var movies: [MovieEntity] = []
    
    // MARK: - MovieListPresenterProtocol
    
    func viewDidLoad() {
        // Verifica status de favoritos para todos os filmes
        interactor?.checkFavoritesStatus(for: movies)
    }
    
    func didSelectMovie(at index: Int) {
        guard index >= 0 && index < movies.count else { return }
        let movie = movies[index]
        router?.navigateToMovieDetail(movieId: movie.id)
    }
    
    func didTapFavoriteButton(at index: Int) {
        guard index >= 0 && index < movies.count else { return }
        let movie = movies[index]
        interactor?.toggleFavorite(movie: movie)
    }
    
    // MARK: - Public Methods (chamado pelo Builder)
    
    func setMovies(_ movies: [MovieEntity]) {
        self.movies = movies
    }
    
    func getMovies() -> [MovieEntity] {
        return movies
    }
}

// MARK: - MovieListInteractorOutputProtocol

extension MovieListPresenter: MovieListInteractorOutputProtocol {
    func didUpdateFavoritesStatus(movies: [MovieEntity]) {
        self.movies = movies
        view?.updateMovies(movies)
    }
    
    func didToggleFavoriteSuccess(movieId: Int, isFavorite: Bool) {
        // Atualiza o filme na lista local
        if let index = movies.firstIndex(where: { $0.id == movieId }) {
            movies[index].isFavorite = isFavorite
            view?.updateFavoriteStatus(movieId: movieId, isFavorite: isFavorite)
        }
    }
    
    func didToggleFavoriteError() {
        view?.showError(message: "Erro ao atualizar favorito. Tente novamente.")
    }
}

