//
//  SearchPresenter.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Protocolo que define a interface do Presenter para o módulo de Busca
protocol SearchPresenterProtocol: AnyObject {
    /// Chamado quando o usuário toca no botão de buscar
    func didTapSearchButton(query: String)
}

/// Presenter do módulo de Busca
/// Coordena a comunicação entre View, Interactor e Router
class SearchPresenter: SearchPresenterProtocol {
    
    // MARK: - Properties
    
    weak var view: SearchViewProtocol?
    var interactor: SearchInteractorProtocol?
    var router: SearchRouterProtocol?
    
    // MARK: - SearchPresenterProtocol
    
    func didTapSearchButton(query: String) {
        // Validação: não permite busca vazia
        let trimmedQuery = query.trimmingCharacters(in: .whitespacesAndNewlines)
        
        if trimmedQuery.isEmpty {
            view?.showError(message: "Por favor, digite o nome de um filme para buscar.")
            return
        }
        
        // Mostra loading
        view?.showLoading()
        
        // Chama o interactor para fazer a busca
        interactor?.searchMovies(query: trimmedQuery)
    }
}

// MARK: - SearchInteractorOutputProtocol

extension SearchPresenter: SearchInteractorOutputProtocol {
    func didSearchMoviesSuccess(movies: [Movie]) {
        view?.hideLoading()
        
        // Converte Movie para MovieEntity
        let movieEntities = movies.map { MovieEntity(from: $0) }
        
        // Navega para a tela de listagem com os resultados
        router?.navigateToMovieList(movies: movieEntities)
    }
    
    func didSearchMoviesError(error: TMDbAPIError) {
        view?.hideLoading()
        
        // Mensagem de erro amigável
        let errorMessage: String
        switch error {
        case .networkError:
            errorMessage = "Erro de conexão. Verifique sua internet e tente novamente."
        case .invalidURL:
            errorMessage = "Erro ao processar a busca. Tente novamente."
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
}

