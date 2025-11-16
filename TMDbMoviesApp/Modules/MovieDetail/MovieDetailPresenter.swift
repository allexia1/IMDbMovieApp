//
//  MovieDetailPresenter.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Protocolo que define a interface do Presenter para o módulo de Detalhes do Filme
protocol MovieDetailPresenterProtocol: AnyObject {
    /// Chamado quando a view é carregada
    func viewDidLoad()
    
    /// Chamado quando o usuário toca no botão de favoritar
    func didTapFavoriteButton()
}

/// Presenter do módulo de Detalhes do Filme
/// Coordena a comunicação entre View, Interactor e Router
class MovieDetailPresenter: MovieDetailPresenterProtocol {
    
    // MARK: - Properties
    
    weak var view: MovieDetailViewProtocol?
    var interactor: MovieDetailInteractorProtocol?
    var router: MovieDetailRouterProtocol?
    
    private var movieId: Int
    private var currentMovie: MovieEntity?
    
    // MARK: - Initialization
    
    init(movieId: Int) {
        self.movieId = movieId
    }
    
    // MARK: - MovieDetailPresenterProtocol
    
    func viewDidLoad() {
        view?.showLoading()
        interactor?.fetchMovieDetails(movieId: movieId)
        interactor?.checkFavoriteStatus(movieId: movieId)
    }
    
    func didTapFavoriteButton() {
        guard let movie = currentMovie else { return }
        interactor?.toggleFavorite(movie: movie)
    }
}

// MARK: - MovieDetailInteractorOutputProtocol

extension MovieDetailPresenter: MovieDetailInteractorOutputProtocol {
    func didFetchMovieDetailsSuccess(movie: MovieDetails) {
        let movieEntity = MovieEntity(from: movie)
        currentMovie = movieEntity
        
        // Verifica status de favorito antes de exibir
        interactor?.checkFavoriteStatus(movieId: movie.id)
    }
    
    func didFetchMovieDetailsError(error: TMDbAPIError) {
        view?.hideLoading()
        
        let errorMessage: String
        switch error {
        case .networkError:
            errorMessage = "Erro de conexão. Verifique sua internet e tente novamente."
        case .invalidURL:
            errorMessage = "Erro ao processar a requisição. Tente novamente."
        case .httpError(let statusCode):
            errorMessage = "Erro do servidor (código: \(statusCode)). Tente novamente mais tarde."
        case .decodingError:
            errorMessage = "Erro ao processar os dados. Tente novamente."
        case .invalidResponse:
            errorMessage = "Resposta inválida do servidor. Tente novamente."
        case .apiKeyMissing:
            errorMessage = "Erro de configuração da API. Entre em contato com o suporte."
        }
        
        view?.showError(message: errorMessage)
    }
    
    func didCheckFavoriteStatus(isFavorite: Bool) {
        if var movie = currentMovie {
            movie.isFavorite = isFavorite
            currentMovie = movie
            view?.updateFavoriteButton(isFavorite: isFavorite)
            
            // Se ainda não exibiu os detalhes, exibe agora
            if let movieToShow = currentMovie {
                view?.hideLoading()
                view?.showMovieDetails(movieToShow)
            }
        }
    }
    
    func didToggleFavoriteSuccess(isFavorite: Bool) {
        if var movie = currentMovie {
            movie.isFavorite = isFavorite
            currentMovie = movie
            view?.updateFavoriteButton(isFavorite: isFavorite)
        }
    }
    
    func didToggleFavoriteError() {
        view?.showError(message: "Erro ao atualizar favorito. Tente novamente.")
    }
}

