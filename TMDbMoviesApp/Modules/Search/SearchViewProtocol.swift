//
//  SearchViewProtocol.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Protocolo que define a interface da View para o módulo de Busca
protocol SearchViewProtocol: AnyObject {
    /// Exibe um erro na tela
    func showError(message: String)
    
    /// Indica que a busca está em andamento
    func showLoading()
    
    /// Indica que a busca terminou
    func hideLoading()
}

