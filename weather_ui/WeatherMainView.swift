//
//  WeatherMainView.swift
//  weather_ui
//
//  Created by Ali Mazen on 06/10/2025.
//

import SwiftUI
struct WeatherMainView: View {
    var degree : Int
    var weatherImage: String
    var body: some View {
        VStack(spacing: 3){
            Image(systemName: weatherImage)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 180, height: 180)
            Text("\(degree)°")
                .font(.system(size: 70, weight: .medium, design: .default))
                .foregroundColor(.white)
                .padding(.bottom,40)
        }
    }
}
