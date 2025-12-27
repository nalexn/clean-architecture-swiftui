//
//  CacheStrategy.swift
//  CountriesSwiftUI
//
//  Copyright © 2024 Alexey Naumov. All rights reserved.
//

import Foundation

protocol CacheStrategy {
    associatedtype Value
    
    func shouldInvalidate(cachedAt: Date) -> Bool
    func cacheValue(_ value: Value, key: String)
    func getCachedValue(for key: String) -> Value?
    func invalidate(key: String)
    func invalidateAll()
}

struct TimedCacheStrategy<Value>: CacheStrategy {
    private let expirationInterval: TimeInterval
    private var cache: [String: (value: Value, timestamp: Date)] = [:]
    
    init(expirationInterval: TimeInterval = 300) {
        self.expirationInterval = expirationInterval
    }
    
    func shouldInvalidate(cachedAt: Date) -> Bool {
        return Date().timeIntervalSince(cachedAt) > expirationInterval
    }
    
    mutating func cacheValue(_ value: Value, key: String) {
        cache[key] = (value, Date())
    }
    
    func getCachedValue(for key: String) -> Value? {
        guard let cached = cache[key] else { return nil }
        return shouldInvalidate(cachedAt: cached.timestamp) ? nil : cached.value
    }
    
    mutating func invalidate(key: String) {
        cache.removeValue(forKey: key)
    }
    
    mutating func invalidateAll() {
        cache.removeAll()
    }
}

struct NoCacheStrategy<Value>: CacheStrategy {
    func shouldInvalidate(cachedAt: Date) -> Bool {
        return true
    }
    
    func cacheValue(_ value: Value, key: String) {
    }
    
    func getCachedValue(for key: String) -> Value? {
        return nil
    }
    
    func invalidate(key: String) {
    }
    
    func invalidateAll() {
    }
}
