//
//  AppConfigRepositoryImpl.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 3/01/26.
//

final class AppConfigRepositoryImpl: AppConfigRepository {

    func fetchInitialConfig(completion: @escaping (Result<Void, Error>) -> Void) {
        FirebaseConfigManager.shared.fetch(completion: completion)
    }
}
