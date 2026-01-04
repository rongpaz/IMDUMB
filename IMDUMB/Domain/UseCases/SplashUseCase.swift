//
//  SplashUseCase.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 3/01/26.
//

final class SplashUseCase {

    private let repository: AppConfigRepository

    // DIP: Dependemos de una abstracción, no de una implementación concreta
    init(repository: AppConfigRepository) {
        self.repository = repository
    }

    func loadInitialData(completion: @escaping (Result<Void, Error>) -> Void) {
        repository.fetchInitialConfig(completion: completion)
    }
}
