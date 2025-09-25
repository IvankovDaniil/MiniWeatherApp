//
//  WeatherCellView.swift
//  MiniWeatherApp
//
//  Created by Даниил Иваньков on 24.09.2025.
//

import UIKit


class WeatherCellView: UITableViewCell {
    private var iconTask: URLSessionDataTask?
    
    func configure(date: String, temp: String, description: String, icon: String) {
        
        if let url = URL(string: "https://openweathermap.org/img/wn/\(icon)@2x.png") {
            iconTask?.cancel()
            
            iconTask = URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
                guard let self = self, let data = data, let image = UIImage(data: data) else { return }
                
                DispatchQueue.main.async {
                    var config = self.defaultContentConfiguration()
                    config.text = "\(date) \(temp)"
                    config.secondaryText = "\(description)"
                    config.image = image
                    self.contentConfiguration = config
                }
            }
        }
        iconTask?.resume()
    }
}
