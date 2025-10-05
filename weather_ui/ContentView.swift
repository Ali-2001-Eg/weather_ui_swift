//
//  ContentView.swift
//  weather_ui
//
//  Created by Ali Mazen on 29/09/2025.
//

import SwiftUI

struct ContentView: View {
    
    var body: some View {
        ZStack{
            BackgroundView(topColor: .blue, bottomColor:  Color("lightBlue"))
            VStack{
                CityName(cityName: "Cupertino , CA")
                WeatherMainView(degree: 22, weatherImage: "cloud.sun.fill")
                WeatherOfWeek(days: weatherData)
                MySpacer()
                CustomButton(
                    onTap: {
                        for i in 0..<4 {
                            print("clicked \(i)")
                        }
                    },
                    label: "Change Day Time",
                    backgroundColor: .white,
                    cornerRadius: 10
                )
                CustomButton(
                    onTap: {
                        print("Custom button tapped!")
                    },
                    label: "Delete",
                    backgroundColor: .red,
                    textColor: .white,
                    cornerRadius: 8,
                   
                )
                MySpacer()
                
            }
        }
        
    }
}

#Preview {
    ContentView()
}
