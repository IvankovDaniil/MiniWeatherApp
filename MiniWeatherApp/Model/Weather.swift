//
//  Weather.swift
//  MiniWeatherApp
//
//  Created by Даниил Иваньков on 23.09.2025.
//

import Foundation

struct ForecastResponse: Codable {
    let list: [ForecastItem]
    let city: City
}

struct ForecastItem: Codable {
    let dt: TimeInterval
    let main: Main
    let weather: [Weather]
}

struct Main: Codable {
    let temp: Double
}

struct Weather: Codable {
    let description: String
    let icon: String
}

struct City: Codable {
    let name: String
}


