//
//  Task+Extensions.swift
//  CountriesSwiftUI
//
//  Copyright © 2024 Alexey Naumov. All rights reserved.
//

import Foundation

extension Task where Failure == Error {
    @discardableResult
    static func delayed(
        priority: TaskPriority? = nil,
        duration: TimeInterval,
        operation: @escaping @Sendable () async throws -> Success
    ) -> Task {
        Task(priority: priority) {
            try await Task<Never, Never>.sleep(nanoseconds: UInt64(duration * 1_000_000_000))
            return try await operation()
        }
    }
}

extension Task where Failure == Never {
    @discardableResult
    static func delayed(
        priority: TaskPriority? = nil,
        duration: TimeInterval,
        operation: @escaping @Sendable () async -> Success
    ) -> Task {
        Task(priority: priority) {
            try? await Task<Never, Never>.sleep(nanoseconds: UInt64(duration * 1_000_000_000))
            return await operation()
        }
    }
}

extension Task {
    func store(in bag: CancelBag) {
        (self as any Cancellable).store(in: bag)
    }
}
