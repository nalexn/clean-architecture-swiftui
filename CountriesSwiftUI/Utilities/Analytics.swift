//
//  Analytics.swift
//  CountriesSwiftUI
//
//  Copyright © 2024 Alexey Naumov. All rights reserved.
//

import Foundation

protocol AnalyticsService {
    func track(event: AnalyticsEvent)
    func setUserProperty(_ value: String, forKey key: String)
}

enum AnalyticsEvent {
    case screenViewed(name: String)
    case itemSelected(name: String, category: String)
    case searchPerformed(query: String)
    case errorOccurred(error: Error)
    case dataRefreshed(source: String)
    
    var name: String {
        switch self {
        case .screenViewed: return "screen_viewed"
        case .itemSelected: return "item_selected"
        case .searchPerformed: return "search_performed"
        case .errorOccurred: return "error_occurred"
        case .dataRefreshed: return "data_refreshed"
        }
    }
    
    var parameters: [String: Any] {
        switch self {
        case .screenViewed(let name):
            return ["screen_name": name]
        case .itemSelected(let name, let category):
            return ["item_name": name, "category": category]
        case .searchPerformed(let query):
            return ["search_query": query]
        case .errorOccurred(let error):
            return ["error_message": error.localizedDescription]
        case .dataRefreshed(let source):
            return ["source": source]
        }
    }
}

struct StubAnalyticsService: AnalyticsService {
    func track(event: AnalyticsEvent) {
    }
    
    func setUserProperty(_ value: String, forKey key: String) {
    }
}

struct ConsoleAnalyticsService: AnalyticsService {
    private let logger = Logger(category: "Analytics")
    
    func track(event: AnalyticsEvent) {
        logger.info("Event: \(event.name), Parameters: \(event.parameters)")
    }
    
    func setUserProperty(_ value: String, forKey key: String) {
        logger.info("User Property - \(key): \(value)")
    }
}
