//
//  NetworkManager.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 3/01/26.
//

import Foundation
import Alamofire

// MARK: - Network Error
enum NetworkError: Error {
    case invalidURL
    case noData
    case decodingError
    case serverError(String)
    case unknown
    
    var localizedDescription: String {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .noData:
            return "No data received"
        case .decodingError:
            return "Failed to decode response"
        case .serverError(let message):
            return "Server error: \(message)"
        case .unknown:
            return "Unknown error occurred"
        }
    }
}

// MARK: - Network Manager Protocol
/// SOLID Principle: Interface Segregation - Clients depend on specific interfaces
protocol NetworkManagerProtocol {
    func request<T: Decodable>(
        endpoint: String,
        method: HTTPMethod,
        parameters: Parameters?,
        completion: @escaping (Result<T, NetworkError>) -> Void
    )
}

// MARK: - Network Manager Implementation
/// Handles all network requests using Alamofire
/// SOLID Principle: Single Responsibility - Only handles network communication
final class NetworkManager: NetworkManagerProtocol {
    
    static let shared = NetworkManager()
    
    private var baseURL: String {
        return AppConfiguration.baseURL
    }
    
    private var apiKey: String {
        return AppConfiguration.apiKey
    }
    
    private init() {}

    
    func request<T: Decodable>(
        endpoint: String,
        method: HTTPMethod = .get,
        parameters: Parameters? = nil,
        completion: @escaping (Result<T, NetworkError>) -> Void
    ) {
        let url = baseURL + endpoint
        
        var params = parameters ?? [:]
        params["api_key"] = apiKey
        
        AF.request(
            url,
            method: method,
            parameters: params,
            encoding: URLEncoding.default
        )
        .validate()
        .responseDecodable(of: T.self) { response in
            switch response.result {
            case .success(let data):
                completion(.success(data))
                
            case .failure(let error):
                if let data = response.data,
                   let errorMessage = String(data: data, encoding: .utf8) {
                    completion(.failure(.serverError(errorMessage)))
                } else {
                    completion(.failure(.unknown))
                }
            }
        }
    }
}

// MARK: - Mock Network Manager
/// Mock implementation for testing
/// SOLID Principle: Dependency Inversion - Easy to swap implementations
final class MockNetworkManager: NetworkManagerProtocol {
    
    var shouldFail = false
    var mockData: Any?
    
    func request<T: Decodable>(
        endpoint: String,
        method: HTTPMethod,
        parameters: Parameters?,
        completion: @escaping (Result<T, NetworkError>) -> Void
    ) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            if self.shouldFail {
                completion(.failure(.serverError("Mock error")))
            } else if let data = self.mockData as? T {
                completion(.success(data))
            } else {
                completion(.failure(.noData))
            }
        }
    }
}
