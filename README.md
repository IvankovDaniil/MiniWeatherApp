# MiniWeatherApp

Простое приложение для отображения прогноза погоды на 4 дня.

## Описание
По техническому заданию приложение должно было получать данные о погоде с Gismeteo API, однако ключа не было.  
Вместо этого используется бесплатный API с OpenWeather.  

Приложение определяет геолокацию пользователя и показывает прогноз погоды на 4 ближайших дня.  
Данные отображаются в таблице (UITableView). При выборе дня открывается детальный экран на SwiftUI с возможностью сохранить прогноз в виде текстового файла в папку "Файлы".

## Технологии
- UIKit - основной экран со списком погоды UITableView 
- SwiftUI - детальный экран прогноза  
- URLSession - загрузка данных и иконок погоды  
- CoreLocation - определение координат пользователя  
- FileManager + UIActivityViewController - сохранение прогноза в файл  

## Скриншоты
| Список прогноза | Детальный экран | Сохранение файла |
|-----------------|-----------------|------------------|
| ![Список](Screenshots/Screen1.PNG) | ![Деталь](Screenshots/Screen2.PNG) | ![Сохранение](Screenshots/Screen3.PNG) |

## Модели
Данные прогноза описаны через Codable структуры:

```swift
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
