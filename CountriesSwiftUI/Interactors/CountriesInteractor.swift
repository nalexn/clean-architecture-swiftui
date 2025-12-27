//
//  CountriesInteractor.swift
//  CountriesSwiftUI
//
//  Created by Alexey on 7/11/24.
//  Copyright © 2024 Alexey Naumov. All rights reserved.
//

protocol CountriesInteractor {
    func refreshCountriesList() async throws
    func loadCountryDetails(country: DBModel.Country, forceReload: Bool) async throws -> DBModel.CountryDetails
}

struct RealCountriesInteractor: CountriesInteractor {

    let webRepository: CountriesWebRepository
    let dbRepository: CountriesDBRepository
    private let logger = Logger.network

    func refreshCountriesList() async throws {
        logger.info("Refreshing countries list")
        let apiCountries = try await webRepository.countries()
        logger.info("Received \(apiCountries.count) countries from API")
        try await dbRepository.store(countries: apiCountries)
        logger.info("Successfully stored countries in database")
    }

    func loadCountryDetails(
        country: DBModel.Country, forceReload: Bool
    ) async throws -> DBModel.CountryDetails {
        logger.info("Loading details for country: \(country.name)")
        if !forceReload,
           let stored = try? await dbRepository.countryDetails(for: country) {
            logger.info("Loaded country details from cache")
            return stored
        }
        logger.info("Fetching country details from API")
        let details = try await webRepository.details(country: country)
        try await dbRepository.store(countryDetails: details, for: country)
        guard let stored = try? await dbRepository.countryDetails(for: country) else {
            logger.error("Failed to retrieve stored country details")
            throw ValueIsMissingError()
        }
        logger.info("Successfully loaded and stored country details")
        return stored
    }
}

struct StubCountriesInteractor: CountriesInteractor {

    func refreshCountriesList() async throws {
    }

    func loadCountryDetails(country: DBModel.Country, forceReload: Bool) async throws -> DBModel.CountryDetails {
        throw ValueIsMissingError()
    }
}
