//
//  FavoritesRouter.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation
import UIKit

/// Protocolo que define a interface do Router para o módulo de Favoritos
protocol FavoritesRouterProtocol: AnyObject {
    /// Navega para a tela de detalhes do filme
    func navigateToMovieDetail(movieId: Int)
}

/// Router do módulo de Favoritos
/// Responsável pela navegação entre telas
class FavoritesRouter: FavoritesRouterProtocol {
    
    // MARK: - Properties
    
    weak var viewController: UIViewController?
    
    // MARK: - FavoritesRouterProtocol
    
    func navigateToMovieDetail(movieId: Int) {
        let detailViewController = MovieDetailModuleBuilder.build(movieId: movieId)
        viewController?.navigationController?.pushViewController(detailViewController, animated: true)
    }
}

