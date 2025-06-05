//
//  CreateMovieTableMirgration.swift
//  MovieApp
//
//  Created by Hardik Modha on 05/06/25.
//

import Foundation
import Fluent

struct CreateMovieTableMirgration: AsyncMigration {
    
    func prepare(on database: any FluentKit.Database) async throws {
        try await database.schema("movies")
            .id()
            .field("title", .string, .required)
            .create()
    }
    
    func revert(on database: any FluentKit.Database) async throws {
        try await database.schema("movies").delete()
    }
}
