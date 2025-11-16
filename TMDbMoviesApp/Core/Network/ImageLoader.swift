//
//  ImageLoader.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import UIKit

/// Classe responsável por carregar imagens de forma assíncrona com cache em memória
/// Usa GCD para operações em background e atualizações na main thread
class ImageLoader {
    
    // MARK: - Singleton
    
    static let shared = ImageLoader()
    
    // MARK: - Properties
    
    private let cache = NSCache<NSString, UIImage>()
    private let session: URLSession
    
    // MARK: - Initialization
    
    private init(session: URLSession = .shared) {
        self.session = session
        // Configura limite do cache (50 MB)
        cache.totalCostLimit = 50 * 1024 * 1024
    }
    
    // MARK: - Public Methods
    
    /// Carrega uma imagem a partir de uma URL
    /// - Parameters:
    ///   - url: URL da imagem
    ///   - completion: Callback com a imagem carregada ou nil em caso de erro
    func loadImage(from url: URL?, completion: @escaping (UIImage?) -> Void) {
        guard let url = url else {
            DispatchQueue.main.async {
                completion(nil)
            }
            return
        }
        
        let urlString = url.absoluteString as NSString
        
        // Verifica se a imagem já está no cache
        if let cachedImage = cache.object(forKey: urlString) {
            DispatchQueue.main.async {
                completion(cachedImage)
            }
            return
        }
        
        // Carrega a imagem em background
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            guard let self = self else {
                DispatchQueue.main.async {
                    completion(nil)
                }
                return
            }
            
            let task = self.session.dataTask(with: url) { data, response, error in
                guard error == nil,
                      let data = data,
                      let image = UIImage(data: data) else {
                    DispatchQueue.main.async {
                        completion(nil)
                    }
                    return
                }
                
                // Salva no cache
                self.cache.setObject(image, forKey: urlString)
                
                // Retorna na main thread
                DispatchQueue.main.async {
                    completion(image)
                }
            }
            
            task.resume()
        }
    }
    
    /// Limpa o cache de imagens
    func clearCache() {
        cache.removeAllObjects()
    }
}

