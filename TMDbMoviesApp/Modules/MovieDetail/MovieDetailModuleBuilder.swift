//
//  MovieDetailModuleBuilder.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation
import UIKit

/// Builder responsável por montar o módulo de Detalhes do Filme com todas as dependências VIPER
class MovieDetailModuleBuilder {
    static func build(movieId: Int) -> UIViewController {
        let view = MovieDetailViewController()
        let interactor = MovieDetailInteractor(apiClient: TMDbAPIClient(), favoritesStore: FavoritesStore())
        let presenter = MovieDetailPresenter(movieId: movieId)
        let router = MovieDetailRouter()
        
        view.presenter = presenter
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        interactor.presenter = presenter
        router.viewController = view
        
        return view
    }
}

