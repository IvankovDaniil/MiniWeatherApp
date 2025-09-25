//
//  LocationService.swift
//  MiniWeatherApp
//
//  Created by Даниил Иваньков on 23.09.2025.
//

import CoreLocation

final class LocationService: NSObject {
    static let shared = LocationService()
    
    private let locationManager = CLLocationManager()
    private var completion: ((Result<CLLocationCoordinate2D, Error>) -> Void)?
    
    private override init () {
        super.init()
        
        locationManager.delegate = self
    }
    
    
    //Получаем координаты
    func requestLocation(completion: @escaping (Result<CLLocationCoordinate2D, Error>) -> Void) {
        self.completion = completion
        
        let status = locationManager.authorizationStatus
        
        switch status {
            
        case .notDetermined:
            locationManager.requestWhenInUseAuthorization()
        case .restricted, .denied:
            let err = NSError(domain: "LocationService", code: 1,
                              userInfo: [NSLocalizedDescriptionKey: "Нет доступа к геолокации"])
            completion(.failure(err))
        case .authorizedAlways , .authorizedWhenInUse:
            locationManager.requestLocation()
        @unknown default:
            let err = NSError(domain: "LocationService", code: 2,
                              userInfo: [NSLocalizedDescriptionKey: "Ошибка"])
            completion(.failure(err))
        }
    }
}

extension LocationService: CLLocationManagerDelegate {
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let location = locations.first {
            completion?(.success(location.coordinate))
            completion = nil 
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        completion?(.failure(error))
        completion = nil
    }
}
