//
//  WeatherDetailView.swift
//  MiniWeatherApp
//
//  Created by Даниил Иваньков on 24.09.2025.
//

import SwiftUI

struct WeatherDetailView: View {
    let date: String
    let temp: String
    let description: String
    let icon: String
    
    
    var body: some View {
        ScrollView {
            VStack {
                HStack {
                    AsyncImage(url: URL(string: "https://openweathermap.org/img/wn/\(icon)@2x.png")) { image in
                        image
                            .resizable()
                            .frame(width: 100, height: 100)
                    } placeholder: {
                        ProgressView()
                    }
                    
                    VStack {
                        Text(date)
                            .font(.title)
                        
                        HStack {
                            Text(temp)
                                .font(.subheadline)
                            
                            Text(description)
                                .font(.subheadline)
                        }
                    }
                }
                
                Button {
                    saveWeather()
                } label: {
                    Text("Скачать")
                        .foregroundStyle(.black)
                        .padding(8)
                        .background {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(.green)
                        }
                }

            }
        }
    }
    
    private func saveWeather() {
        let content = """
        Прогноз погоды:
        Дата: \(date)
        Погода: \(temp)
        Описание: \(description)
        """
        
        let fileName = "weather_\(date).txt"
        
        if let dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first {
            let fileURL = dir.appendingPathComponent(fileName)
            do {
                
                try content.write(to: fileURL, atomically: true, encoding: .utf8)
                
                let activityVC = UIActivityViewController(activityItems: [fileURL], applicationActivities: nil)
                if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                   let root = scene.windows.first?.rootViewController {
                    root.present(activityVC, animated: true)
                }
                
                print("Файл сохранен")
            } catch {
                print("Ошибка при записи файла")
            }
        }
    }
}
