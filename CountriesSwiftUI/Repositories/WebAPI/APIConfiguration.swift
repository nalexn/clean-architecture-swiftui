//
//  APIConfiguration.swift
//  CountriesSwiftUI
//
//  Copyright © 2024 Alexey Naumov. All rights reserved.
//

import Foundation

struct APIConfiguration {
    let baseURL: String
    let timeout: TimeInterval
    let cachePolicy: URLRequest.CachePolicy
    
    static let production = APIConfiguration(
        baseURL: "https://restcountries.com/v2",
        timeout: 60,
        cachePolicy: .returnCacheDataElseLoad
    )
    
    static let development = APIConfiguration(
        baseURL: "https://restcountries.com/v2",
        timeout: 30,
        cachePolicy: .reloadIgnoringLocalCacheData
    )
}

extension APIConfiguration {
    static var current: APIConfiguration {
        #if DEBUG
        return .development
        #else
        return .production
        #endif
    }
}
