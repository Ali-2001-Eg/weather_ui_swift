//
//  CityName.swift
//  weather_ui
//
//  Created by Ali Mazen on 06/10/2025.
//

import SwiftUI
struct CityName : View {
    let cityName : String
    var body: some View {
        Text(cityName)
            .font(.system(size: 32, weight: .medium, design: .default))
            .foregroundColor(.white)
            .padding()
    }
}
