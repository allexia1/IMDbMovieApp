//
//  MovieListRouter.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation
import UIKit

/// Protocolo que define a interface do Router para o módulo de Listagem de Filmes
protocol MovieListRouterProtocol: AnyObject {
    /// Navega para a tela de detalhes do filme
    func navigateToMovieDetail(movieId: Int)
}

/// Router do módulo de Listagem de Filmes
/// Responsável pela navegação entre telas
class MovieListRouter: MovieListRouterProtocol {
    
    // MARK: - Properties
    
    weak var viewController: UIViewController?
    
    // MARK: - MovieListRouterProtocol
    
    func navigateToMovieDetail(movieId: Int) {
        let detailViewController = MovieDetailModuleBuilder.build(movieId: movieId)
        viewController?.navigationController?.pushViewController(detailViewController, animated: true)
    }
}

