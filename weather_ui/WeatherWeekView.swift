//
//  WeatherWeekView.swift
//  weather_ui
//
//  Created by Ali Mazen on 06/10/2025.
//

import SwiftUI
struct WeatherWeekView : View {
    var dayOfWeek: String
    var imageName: String
    @State var temperature: String = "0C"
    var body: some View {
        VStack(spacing: 10){
            Text(dayOfWeek.uppercased())
                .font(.system(size: 20, weight: .medium, design: .default))
                .foregroundColor(.white)
            Image(systemName: imageName)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 40, height: 40)
        
                    
            Text("\(temperature)°")
                .font(.system(size: 20, weight: .medium, design: .default))
                .foregroundColor(.white)
            
        }
    }
}
