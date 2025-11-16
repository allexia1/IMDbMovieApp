//
//  SearchModuleBuilder.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation
import UIKit

/// Builder responsável por montar o módulo de Busca com todas as dependências VIPER
class SearchModuleBuilder {
    static func build() -> UIViewController {
        return SearchRouter.createModule()
    }
}

