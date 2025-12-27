//
//  Constants.swift
//  CountriesSwiftUI
//
//  Copyright © 2024 Alexey Naumov. All rights reserved.
//

import Foundation
import CoreGraphics

enum Constants {
    
    enum UI {
        static let flagImageWidth: CGFloat = 120
        static let flagImageHeight: CGFloat = 80
    }
    
    enum Network {
        static let timeoutInterval: TimeInterval = 60
        static let resourceTimeout: TimeInterval = 120
        static let maxConnectionsPerHost = 5
    }
    
    enum LocalizedStrings {
        static let countries = "Countries"
        static let basicInfo = "Basic Info"
        static let currencies = "Currencies"
        static let neighboringCountries = "Neighboring countries"
        static let code = "Code"
        static let population = "Population"
        static let capital = "Capital"
        static let allowPush = "Allow Push"
        static let cancelLoading = "Cancel loading"
        static let noMatchesFound = "No matches found"
        static let runningTests = "Running unit tests"
        static let databaseIssue = "⚠️ There is an issue with local database"
    }
    
    enum API {
        static let allCountriesFields = "name,translations,population,flag,alpha3Code"
        static let flagBaseURL = "https://flagcdn.com/w640/"
    }
}
