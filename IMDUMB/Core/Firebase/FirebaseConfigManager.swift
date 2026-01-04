//
//  FirebaseConfigManager.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 3/01/26.
//

import FirebaseRemoteConfig

final class FirebaseConfigManager {

    static let shared = FirebaseConfigManager()
    private let remoteConfig = RemoteConfig.remoteConfig()

    private init() {
        let settings = RemoteConfigSettings()
        settings.minimumFetchInterval = 0
        remoteConfig.configSettings = settings
    }

    func fetch(completion: @escaping (Result<Void, Error>) -> Void) {
        remoteConfig.fetchAndActivate { _, error in
            if let error = error {
                completion(.failure(error))
            } else {
                completion(.success(()))
            }
        }
    }
}
