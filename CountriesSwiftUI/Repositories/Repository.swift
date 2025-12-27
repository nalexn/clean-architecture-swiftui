//
//  Repository.swift
//  CountriesSwiftUI
//
//  Copyright © 2024 Alexey Naumov. All rights reserved.
//

import Foundation

protocol Repository {
    associatedtype Entity
    associatedtype Identifier
}

protocol ReadableRepository: Repository {
    func fetch(id: Identifier) async throws -> Entity?
    func fetchAll() async throws -> [Entity]
}

protocol WritableRepository: Repository {
    func save(_ entity: Entity) async throws
    func save(_ entities: [Entity]) async throws
    func delete(id: Identifier) async throws
}

protocol CRUDRepository: ReadableRepository, WritableRepository {
    func update(_ entity: Entity) async throws
}
