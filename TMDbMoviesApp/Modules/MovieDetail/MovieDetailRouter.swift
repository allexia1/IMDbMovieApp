//
//  MovieDetailRouter.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation
import UIKit

/// Protocolo que define a interface do Router para o módulo de Detalhes do Filme
protocol MovieDetailRouterProtocol: AnyObject {
}

/// Router do módulo de Detalhes do Filme
/// Responsável pela navegação entre telas (neste caso, não há navegação adicional)
class MovieDetailRouter: MovieDetailRouterProtocol {
    
    // MARK: - Properties
    
    weak var viewController: UIViewController?
}

