//
//  MovieListModuleBuilder.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation
import UIKit

/// Builder responsável por montar o módulo de Listagem de Filmes com todas as dependências VIPER
class MovieListModuleBuilder {
    static func build(with movies: [MovieEntity]) -> UIViewController {
        let view = MovieListViewController()
        let interactor = MovieListInteractor(favoritesStore: FavoritesStore())
        let presenter = MovieListPresenter()
        let router = MovieListRouter()
        
        view.presenter = presenter
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        interactor.presenter = presenter
        router.viewController = view
        
        // Configura os filmes no presenter
        presenter.setMovies(movies)
        
        return view
    }
}

