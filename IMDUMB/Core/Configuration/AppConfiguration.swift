//
//  AppConfiguration.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 3/01/26.
//

import Foundation

// MARK: - App Configuration
/// Centralized configuration for the app
/// SOLID Principle: Single Responsibility - Manages app configuration
struct AppConfiguration {
    
    // MARK: - Environment
    enum Environment {
        case development
        case staging
        case production
        
        var baseURL: String {
            switch self {
            case .development, .staging, .production:
                return "https://api.themoviedb.org/3"
            }
        }
        
        var tmdbAPIKey: String {
            // TODO: Replace with your TMDB API Key
            // Get it from: https://www.themoviedb.org/settings/api
            return "YOUR_TMDB_API_KEY_HERE"
        }
    }
    
    // MARK: - Current Environment
    static var current: Environment {
        #if DEBUG
        return .development
        #else
        return .production
        #endif
    }
    
    // MARK: - API Configuration
    static var baseURL: String {
        return current.baseURL
    }
    
    static var apiKey: String {
        return current.tmdbAPIKey
    }
}
