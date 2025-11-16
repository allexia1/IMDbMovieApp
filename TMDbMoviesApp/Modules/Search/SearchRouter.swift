//
//  SearchRouter.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation
import UIKit

/// Protocolo que define a interface do Router para o módulo de Busca
protocol SearchRouterProtocol: AnyObject {
    /// Navega para a tela de listagem de filmes
    func navigateToMovieList(movies: [MovieEntity])
    
    /// Navega para a tela de favoritos
    static func createModule() -> UIViewController
}

/// Router do módulo de Busca
/// Responsável pela navegação entre telas
class SearchRouter: SearchRouterProtocol {
    
    // MARK: - Properties
    
    weak var viewController: UIViewController?
    
    // MARK: - SearchRouterProtocol
    
    func navigateToMovieList(movies: [MovieEntity]) {
        let movieListViewController = MovieListModuleBuilder.build(with: movies)
        viewController?.navigationController?.pushViewController(movieListViewController, animated: true)
    }
    
    static func createModule() -> UIViewController {
        let view = SearchViewController()
        let interactor = SearchInteractor(apiClient: TMDbAPIClient())
        let presenter = SearchPresenter()
        let router = SearchRouter()
        
        view.presenter = presenter
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        interactor.presenter = presenter
        router.viewController = view
        
        return view
    }
}

