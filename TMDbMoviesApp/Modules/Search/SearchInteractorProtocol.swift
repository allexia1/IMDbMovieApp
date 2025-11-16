//
//  SearchInteractorProtocol.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Protocolo que define a interface do Interactor para o módulo de Busca
protocol SearchInteractorProtocol: AnyObject {
    /// Busca filmes pelo termo informado
    func searchMovies(query: String)
}

/// Protocolo para o Presenter se comunicar com o Interactor
protocol SearchInteractorOutputProtocol: AnyObject {
    /// Notifica que a busca foi bem-sucedida
    func didSearchMoviesSuccess(movies: [Movie])
    
    /// Notifica que a busca falhou
    func didSearchMoviesError(error: TMDbAPIError)
}

