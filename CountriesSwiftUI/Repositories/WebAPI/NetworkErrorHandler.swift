//
//  NetworkErrorHandler.swift
//  CountriesSwiftUI
//
//  Copyright © 2024 Alexey Naumov. All rights reserved.
//

import Foundation

protocol NetworkErrorHandler {
    func handle(error: APIError) -> String
    func shouldRetry(error: APIError) -> Bool
}

struct DefaultNetworkErrorHandler: NetworkErrorHandler {
    
    func handle(error: APIError) -> String {
        switch error {
        case .invalidURL:
            return NSLocalizedString("Invalid URL address", comment: "")
        case .httpCode(let code):
            return handleHTTPCode(code)
        case .unexpectedResponse:
            return NSLocalizedString("Unexpected response from the server", comment: "")
        case .imageDeserialization:
            return NSLocalizedString("Cannot load image", comment: "")
        }
    }
    
    func shouldRetry(error: APIError) -> Bool {
        switch error {
        case .httpCode(let code):
            return code >= 500
        case .unexpectedResponse:
            return true
        default:
            return false
        }
    }
    
    private func handleHTTPCode(_ code: HTTPCode) -> String {
        switch code {
        case 400:
            return NSLocalizedString("Bad request", comment: "")
        case 401:
            return NSLocalizedString("Unauthorized access", comment: "")
        case 403:
            return NSLocalizedString("Access forbidden", comment: "")
        case 404:
            return NSLocalizedString("Resource not found", comment: "")
        case 500...599:
            return NSLocalizedString("Server error. Please try again later", comment: "")
        default:
            return NSLocalizedString("Unexpected HTTP code: \(code)", comment: "")
        }
    }
}
