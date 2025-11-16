//
//  TMDbAPIClient.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation

/// Cliente para consumir a API do The Movie Database (TMDb)
/// Usa URLSession e GCD para operações assíncronas
class TMDbAPIClient: TMDbAPIClientProtocol {
    
    // MARK: - Properties
    
    private let baseURL = "https://api.themoviedb.org/3"
    private let imageBaseURL = "https://image.tmdb.org/t/p/w500"
    private let apiKey: String
    private let session: URLSession
    
    // MARK: - Initialization
    
    init(apiKey: String, session: URLSession = .shared) {
        self.apiKey = apiKey
        self.session = session
    }
    
    // MARK: - Convenience Initializer (lê API Key do Info.plist)
    
    convenience init() {
        guard let apiKey = Bundle.main.object(forInfoDictionaryKey: "TMDbAPIKey") as? String,
              !apiKey.isEmpty,
              apiKey != "YOUR_API_KEY_HERE" else {
            fatalError("TMDbAPIKey não configurada no Info.plist. Por favor, configure sua API Key.")
        }
        self.init(apiKey: apiKey)
    }
    
    // MARK: - Public Methods
    
    func searchMovies(query: String, completion: @escaping (Result<[Movie], TMDbAPIError>) -> Void) {
        // Validação da query
        guard !query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            DispatchQueue.main.async {
                completion(.failure(.invalidURL))
            }
            return
        }
        
        // Monta a URL
        guard var urlComponents = URLComponents(string: "\(baseURL)/search/movie") else {
            DispatchQueue.main.async {
                completion(.failure(.invalidURL))
            }
            return
        }
        
        urlComponents.queryItems = [
            URLQueryItem(name: "api_key", value: apiKey),
            URLQueryItem(name: "query", value: query),
            URLQueryItem(name: "language", value: "pt-BR")
        ]
        
        guard let url = urlComponents.url else {
            DispatchQueue.main.async {
                completion(.failure(.invalidURL))
            }
            return
        }
        
        // Faz a requisição em background
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            guard let self = self else { return }
            
            var request = URLRequest(url: url)
            request.httpMethod = "GET"
            request.setValue("application/json", forHTTPHeaderField: "Accept")
            
            let task = self.session.dataTask(with: request) { data, response, error in
                // Trata erros de rede
                if let error = error {
                    DispatchQueue.main.async {
                        completion(.failure(.networkError(error)))
                    }
                    return
                }
                
                // Valida resposta HTTP
                guard let httpResponse = response as? HTTPURLResponse else {
                    DispatchQueue.main.async {
                        completion(.failure(.invalidResponse))
                    }
                    return
                }
                
                guard (200...299).contains(httpResponse.statusCode) else {
                    DispatchQueue.main.async {
                        completion(.failure(.httpError(statusCode: httpResponse.statusCode)))
                    }
                    return
                }
                
                // Valida dados
                guard let data = data else {
                    DispatchQueue.main.async {
                        completion(.failure(.invalidResponse))
                    }
                    return
                }
                
                // Decodifica JSON
                do {
                    let decoder = JSONDecoder()
                    let searchResponse = try decoder.decode(MovieSearchResponse.self, from: data)
                    DispatchQueue.main.async {
                        completion(.success(searchResponse.results))
                    }
                } catch {
                    DispatchQueue.main.async {
                        completion(.failure(.decodingError(error)))
                    }
                }
            }
            
            task.resume()
        }
    }
    
    func getMovieDetails(movieId: Int, completion: @escaping (Result<MovieDetails, TMDbAPIError>) -> Void) {
        // Monta a URL
        guard var urlComponents = URLComponents(string: "\(baseURL)/movie/\(movieId)") else {
            DispatchQueue.main.async {
                completion(.failure(.invalidURL))
            }
            return
        }
        
        urlComponents.queryItems = [
            URLQueryItem(name: "api_key", value: apiKey),
            URLQueryItem(name: "language", value: "pt-BR")
        ]
        
        guard let url = urlComponents.url else {
            DispatchQueue.main.async {
                completion(.failure(.invalidURL))
            }
            return
        }
        
        // Faz a requisição em background
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            guard let self = self else { return }
            
            var request = URLRequest(url: url)
            request.httpMethod = "GET"
            request.setValue("application/json", forHTTPHeaderField: "Accept")
            
            let task = self.session.dataTask(with: request) { data, response, error in
                // Trata erros de rede
                if let error = error {
                    DispatchQueue.main.async {
                        completion(.failure(.networkError(error)))
                    }
                    return
                }
                
                // Valida resposta HTTP
                guard let httpResponse = response as? HTTPURLResponse else {
                    DispatchQueue.main.async {
                        completion(.failure(.invalidResponse))
                    }
                    return
                }
                
                guard (200...299).contains(httpResponse.statusCode) else {
                    DispatchQueue.main.async {
                        completion(.failure(.httpError(statusCode: httpResponse.statusCode)))
                    }
                    return
                }
                
                // Valida dados
                guard let data = data else {
                    DispatchQueue.main.async {
                        completion(.failure(.invalidResponse))
                    }
                    return
                }
                
                // Decodifica JSON
                do {
                    let decoder = JSONDecoder()
                    let movieDetails = try decoder.decode(MovieDetails.self, from: data)
                    DispatchQueue.main.async {
                        completion(.success(movieDetails))
                    }
                } catch {
                    DispatchQueue.main.async {
                        completion(.failure(.decodingError(error)))
                    }
                }
            }
            
            task.resume()
        }
    }
    
    // MARK: - Helper Methods
    
    /// Retorna a URL completa da imagem do poster
    static func posterImageURL(path: String?) -> URL? {
        guard let path = path else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w500\(path)")
    }
    
    /// Retorna a URL completa da imagem de backdrop
    static func backdropImageURL(path: String?) -> URL? {
        guard let path = path else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w1280\(path)")
    }
}

