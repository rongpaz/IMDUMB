//
//  AppConfigRepository.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 3/01/26.
//

protocol AppConfigRepository {
    func fetchInitialConfig(completion: @escaping (Result<Void, Error>) -> Void)
}
