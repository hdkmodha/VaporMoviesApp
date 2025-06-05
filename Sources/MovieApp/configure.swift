import Vapor
import Fluent
import FluentPostgresDriver

// configures your application
public func configure(_ app: Application) async throws {
    // uncomment to serve files from /Public folder
    // app.middleware.use(FileMiddleware(publicDirectory: app.directory.publicDirectory))

    // register routes
    
    app.databases.use(.postgres(configuration: .init(hostname: "localhost", port: 5432, username: "admin", password: "admin", database: "movies", tls: .disable), decodingContext: .default), as: .psql)
    
    //register migration
    app.migrations.add(CreateMovieTableMirgration())
    
    try routes(app)
}
