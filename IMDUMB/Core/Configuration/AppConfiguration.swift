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
            return "5b11a0180e99dc5fd121b04486a0814c"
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

extension AppConfiguration {

    enum DataSource {
        case mock
        case remote
    }

    static var dataSource: DataSource {
        #if DEBUG
        return .remote
        #else
        return .remote
        #endif
    }
}
