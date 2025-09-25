//
//  WeatherViewController.swift
//  MiniWeatherApp
//
//  Created by Даниил Иваньков on 23.09.2025.
//

import UIKit
import SwiftUI


class WeatherViewController: UIViewController {
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationController?.navigationBar.prefersLargeTitles = true
        
        view.addSubview(tableView)
        viewWeather()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if let indexPath = tableView.indexPathForSelectedRow {
            tableView.deselectRow(at: indexPath, animated: true)
        }
    }
    
    private var weatherForecast: ForecastResponse?
    
    lazy var tableView: UITableView = {
        $0.register(WeatherCellView.self, forCellReuseIdentifier: "cell")
        $0.dataSource = self
        $0.delegate = self
        return $0
    }(UITableView(frame: view.bounds, style: .insetGrouped))
    
    func viewWeather() {
        LocationService.shared.requestLocation { result in
            switch result {
            case .success(let coord):
                NetworkServices.shared.getCurrentWeather(lat: coord.latitude, lon: coord.longitude) { result in
                    switch result {
                        
                    case .success(let data):
                        self.weatherForecast = data
                        DispatchQueue.main.async {
                            self.title = data.city.name
                            self.tableView.reloadData()
                        }
                    case .failure(let err):
                        print(err.localizedDescription)
                    }
                }
            case .failure(let err):
                print(err.localizedDescription)
            }
        }
    }
    
    private func setUpWheatherView(for item: ForecastItem) -> (
        date: String,
        temp: String,
        description: String,
        icon: String)
    {
        let date = Date(timeIntervalSince1970: item.dt)
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yy"
        let dateString = formatter.string(from: date)
        
        let tempString = "\(Int(item.main.temp))°C"

        let description = item.weather.first?.description ?? ""
        let icon = item.weather.first?.icon ?? "01d"
        
        return (dateString, tempString, description, icon)
    }
}

extension WeatherViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        4
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as? WeatherCellView else {
            return UITableViewCell()
        }

        let forecastIndex = indexPath.row * 8
        guard let itemCell = weatherForecast?.list[forecastIndex] else { return cell }
        
        let wheather = setUpWheatherView(for: itemCell)
        
        cell.accessoryType = .disclosureIndicator

        cell.configure(date: wheather.date, temp: wheather.temp, description: wheather.description, icon: wheather.icon)
        
        return cell
    }
}

extension WeatherViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let forecastIndex = indexPath.row * 8
        guard let itemCell = weatherForecast?.list[forecastIndex] else { return }
        
        let wheather = setUpWheatherView(for: itemCell)
        
        let detailView = WeatherDetailView(date: wheather.date, temp: wheather.temp, description: wheather.description, icon: wheather.icon)
        let hostingController = UIHostingController(rootView: detailView)
        
        navigationController?.pushViewController(hostingController, animated: true)
    }
}

