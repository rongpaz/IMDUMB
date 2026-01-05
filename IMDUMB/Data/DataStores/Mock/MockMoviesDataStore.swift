//
//  MockMoviesDataStore.swift
//  IMDUMB
//
//  Created by Ronald Paz Aguilar on 4/01/26.
//

final class MockMoviesDataStore {

    func getMovies(for category: MovieCategory) -> [Movie] {
        return [
            Movie(
                id: 1,
                title: "\(category.title) Movie 1",
                overview: "This is a mock overview for movie 1 in \(category.title).",
                posterPath: nil,
                backdropPath: nil,
                voteAverage: 7.8,
                releaseDate: "2024-01-01",
                genreIds: [28, 12]
            ),
            Movie(
                id: 2,
                title: "\(category.title) Movie 2",
                overview: "This is a mock overview for movie 2 in \(category.title).",
                posterPath: nil,
                backdropPath: nil,
                voteAverage: 8.1,
                releaseDate: "2023-11-10",
                genreIds: [35]
            ),
            Movie(
                id: 3,
                title: "\(category.title) Movie 3",
                overview: "This is a mock overview for movie 3 in \(category.title).",
                posterPath: nil,
                backdropPath: nil,
                voteAverage: 6.9,
                releaseDate: "2022-08-20",
                genreIds: [18]
            )
        ]
    }
}
