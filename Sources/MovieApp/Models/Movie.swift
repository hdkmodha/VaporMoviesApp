//
//  Movie.swift
//  MovieApp
//
//  Created by Hardik Modha on 05/06/25.
//

import Foundation
import Fluent
import Vapor

final class Movie: Model, @unchecked Sendable, Content {
    
    static let schema: String = "movies"
    
    @ID(key: .id)
    var id: UUID?
    
    @Field(key: "title")
    var title: String
    
    init() {}
    
    init(id: UUID? = nil, title: String) {
        self.id = id
        self.title = title
    }
    
    
}
