//
//  SearchInteractor.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Interactor do módulo de Busca
/// Responsável pela lógica de negócio e comunicação com a camada de rede
class SearchInteractor: SearchInteractorProtocol {
    
    // MARK: - Properties
    
    weak var presenter: SearchInteractorOutputProtocol?
    private let apiClient: TMDbAPIClientProtocol
    
    // MARK: - Initialization
    
    init(apiClient: TMDbAPIClientProtocol) {
        self.apiClient = apiClient
    }
    
    // MARK: - SearchInteractorProtocol
    
    func searchMovies(query: String) {
        apiClient.searchMovies(query: query) { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success(let movies):
                self.presenter?.didSearchMoviesSuccess(movies: movies)
            case .failure(let error):
                self.presenter?.didSearchMoviesError(error: error)
            }
        }
    }
}

