//
//  WeatherWeek.swift
//  weather_ui
//
//  Created by Ali Mazen on 06/10/2025.
//

import SwiftUI
// Define your data model
struct WeatherDay: Identifiable {
    let id = UUID()
    let dayOfWeek: String
    let imageName: String
    let temperature: String
}

struct WeatherOfWeek: View {
    var days: [WeatherDay] // Array of custom objects
    
    var body: some View {
        HStack(spacing: 25) {
            ForEach(days) { day in
                WeatherWeekView(
                    dayOfWeek: day.dayOfWeek,
                    imageName: day.imageName,
                    temperature: day.temperature
                )
            }
        }
    }
}
