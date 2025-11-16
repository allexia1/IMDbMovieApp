//
//  FavoritesModuleBuilder.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation
import UIKit

/// Builder responsável por montar o módulo de Favoritos com todas as dependências VIPER
class FavoritesModuleBuilder {
    static func build() -> UIViewController {
        let view = FavoritesViewController()
        let interactor = FavoritesInteractor(favoritesStore: FavoritesStore())
        let presenter = FavoritesPresenter()
        let router = FavoritesRouter()
        
        view.presenter = presenter
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        interactor.presenter = presenter
        router.viewController = view
        
        return view
    }
}

