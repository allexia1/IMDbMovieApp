//
//  MovieDetailViewProtocol.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Protocolo que define a interface da View para o módulo de Detalhes do Filme
protocol MovieDetailViewProtocol: AnyObject {
    /// Exibe os detalhes do filme
    func showMovieDetails(_ movie: MovieEntity)
    
    /// Exibe um erro na tela
    func showError(message: String)
    
    /// Indica que está carregando
    func showLoading()
    
    /// Indica que terminou de carregar
    func hideLoading()
    
    /// Atualiza o estado do botão de favorito
    func updateFavoriteButton(isFavorite: Bool)
}

