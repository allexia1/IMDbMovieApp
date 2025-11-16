//
//  FavoritesStore.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation
import CoreData
import UIKit

/// Implementação do gerenciamento de favoritos usando Core Data
/// Todas as operações pesadas são feitas em background usando GCD
class FavoritesStore: FavoritesStoreProtocol {
    
    // MARK: - Properties
    
    private let persistentContainer: NSPersistentContainer
    
    // MARK: - Initialization
    
    init(persistentContainer: NSPersistentContainer) {
        self.persistentContainer = persistentContainer
    }
    
    // MARK: - Convenience Initializer
    
    convenience init() {
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else {
            fatalError("AppDelegate não encontrado")
        }
        self.init(persistentContainer: appDelegate.persistentContainer)
    }
    
    // MARK: - Private Helpers
    
    private func getContext() -> NSManagedObjectContext {
        return persistentContainer.viewContext
    }
    
    private func getBackgroundContext() -> NSManagedObjectContext {
        return persistentContainer.newBackgroundContext()
    }
    
    // MARK: - FavoritesStoreProtocol Implementation
    
    func saveFavorite(_ movie: MovieEntity, completion: @escaping (Bool) -> Void) {
        let backgroundContext = getBackgroundContext()
        
        backgroundContext.perform {
            // Verifica se já existe
            let fetchRequest: NSFetchRequest<FavoriteMovie> = FavoriteMovie.fetchRequest()
            fetchRequest.predicate = NSPredicate(format: "id == %d", movie.id)
            
            do {
                let existing = try backgroundContext.fetch(fetchRequest)
                
                if existing.isEmpty {
                    // Cria novo favorito
                    let favoriteMovie = FavoriteMovie(context: backgroundContext)
                    favoriteMovie.id = Int32(movie.id)
                    favoriteMovie.title = movie.title
                    favoriteMovie.originalTitle = movie.originalTitle
                    favoriteMovie.overview = movie.overview
                    favoriteMovie.releaseDate = movie.releaseDate
                    favoriteMovie.posterPath = movie.posterPath
                    favoriteMovie.backdropPath = movie.backdropPath
                    favoriteMovie.voteAverage = movie.voteAverage
                    favoriteMovie.budget = Int64(movie.budget ?? 0)
                    favoriteMovie.revenue = Int64(movie.revenue ?? 0)
                    
                    try backgroundContext.save()
                    DispatchQueue.main.async {
                        completion(true)
                    }
                } else {
                    // Já existe, retorna sucesso
                    DispatchQueue.main.async {
                        completion(true)
                    }
                }
            } catch {
                print("Erro ao salvar favorito: \(error)")
                DispatchQueue.main.async {
                    completion(false)
                }
            }
        }
    }
    
    func removeFavorite(movieId: Int, completion: @escaping (Bool) -> Void) {
        let backgroundContext = getBackgroundContext()
        
        backgroundContext.perform {
            let fetchRequest: NSFetchRequest<FavoriteMovie> = FavoriteMovie.fetchRequest()
            fetchRequest.predicate = NSPredicate(format: "id == %d", movieId)
            
            do {
                let favorites = try backgroundContext.fetch(fetchRequest)
                favorites.forEach { backgroundContext.delete($0) }
                
                try backgroundContext.save()
                DispatchQueue.main.async {
                    completion(true)
                }
            } catch {
                print("Erro ao remover favorito: \(error)")
                DispatchQueue.main.async {
                    completion(false)
                }
            }
        }
    }
    
    func isFavorite(movieId: Int, completion: @escaping (Bool) -> Void) {
        let backgroundContext = getBackgroundContext()
        
        backgroundContext.perform {
            let fetchRequest: NSFetchRequest<FavoriteMovie> = FavoriteMovie.fetchRequest()
            fetchRequest.predicate = NSPredicate(format: "id == %d", movieId)
            
            do {
                let count = try backgroundContext.count(for: fetchRequest)
                DispatchQueue.main.async {
                    completion(count > 0)
                }
            } catch {
                print("Erro ao verificar favorito: \(error)")
                DispatchQueue.main.async {
                    completion(false)
                }
            }
        }
    }
    
    func getAllFavorites(completion: @escaping ([MovieEntity]) -> Void) {
        let backgroundContext = getBackgroundContext()
        
        backgroundContext.perform {
            let fetchRequest: NSFetchRequest<FavoriteMovie> = FavoriteMovie.fetchRequest()
            fetchRequest.sortDescriptors = [NSSortDescriptor(key: "title", ascending: true)]
            
            do {
                let favorites = try backgroundContext.fetch(fetchRequest)
                let entities = favorites.map { favorite -> MovieEntity in
                    return MovieEntity(
                        id: Int(favorite.id),
                        title: favorite.title ?? "",
                        originalTitle: favorite.originalTitle ?? "",
                        overview: favorite.overview,
                        releaseDate: favorite.releaseDate,
                        posterPath: favorite.posterPath,
                        backdropPath: favorite.backdropPath,
                        voteAverage: favorite.voteAverage,
                        budget: Int(favorite.budget),
                        revenue: Int(favorite.revenue),
                        isFavorite: true
                    )
                }
                
                DispatchQueue.main.async {
                    completion(entities)
                }
            } catch {
                print("Erro ao buscar favoritos: \(error)")
                DispatchQueue.main.async {
                    completion([])
                }
            }
        }
    }
    
    func getFavorite(movieId: Int, completion: @escaping (MovieEntity?) -> Void) {
        let backgroundContext = getBackgroundContext()
        
        backgroundContext.perform {
            let fetchRequest: NSFetchRequest<FavoriteMovie> = FavoriteMovie.fetchRequest()
            fetchRequest.predicate = NSPredicate(format: "id == %d", movieId)
            
            do {
                let favorites = try backgroundContext.fetch(fetchRequest)
                if let favorite = favorites.first {
                    let entity = MovieEntity(
                        id: Int(favorite.id),
                        title: favorite.title ?? "",
                        originalTitle: favorite.originalTitle ?? "",
                        overview: favorite.overview,
                        releaseDate: favorite.releaseDate,
                        posterPath: favorite.posterPath,
                        backdropPath: favorite.backdropPath,
                        voteAverage: favorite.voteAverage,
                        budget: Int(favorite.budget),
                        revenue: Int(favorite.revenue),
                        isFavorite: true
                    )
                    DispatchQueue.main.async {
                        completion(entity)
                    }
                } else {
                    DispatchQueue.main.async {
                        completion(nil)
                    }
                }
            } catch {
                print("Erro ao buscar favorito: \(error)")
                DispatchQueue.main.async {
                    completion(nil)
                }
            }
        }
    }
}

