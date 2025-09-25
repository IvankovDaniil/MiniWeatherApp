//
//  NetwordServices.swift
//  MiniWeatherApp
//
//  Created by Даниил Иваньков on 23.09.2025.
//

import Foundation

final class NetworkServices {
    static let shared = NetworkServices()
    
    private init() {}
    
    private let apiKey = Bundle.main.infoDictionary?["GISMETEO_API_KEY"] as? String
    private let baseURL = "https://api.openweathermap.org/data/2.5/forecast"
    
    func getCurrentWeather(lat: Double, lon: Double, completion: @escaping ((Result<ForecastResponse, Error>) -> Void)) {
        
        var components = URLComponents(string: baseURL)!
        components.queryItems = [
            URLQueryItem(name: "lat", value: "\(lat)"),
            URLQueryItem(name: "lon", value: "\(lon)"),
            URLQueryItem(name: "appid", value: "\(apiKey!)"),
            URLQueryItem(name: "units", value: "metric"),
            URLQueryItem(name: "lang", value: "ru")
        ]
        
        
        
        guard let url = components.url else {
            completion(.failure(NSError(domain: "error url", code: 1)))
            return
        }
        
        let request = URLRequest(url: url)
        
        let task = URLSession.shared.dataTask(with: request) { data, _, err  in
            if let err = err {
                completion(.failure(err))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "network error", code: 2)))
                return
            }
            do {
                let weather = try JSONDecoder().decode(ForecastResponse.self, from: data)
                DispatchQueue.main.async {
                    completion(.success(weather))
                }
            } catch {
                print(error.localizedDescription)
            }
        }
        task.resume()
    }
}

