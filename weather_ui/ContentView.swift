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
            LinearGradient(gradient:Gradient(colors: [.blue, Color("lightBlue")]),
                           startPoint:.topLeading,
                           endPoint:.bottomTrailing
            ).edgesIgnoringSafeArea(.all)
            VStack{
                Text("Cupertino , CA")
                    .font(.system(size: 32, weight: .medium, design: .default))
                    .foregroundColor(.white)
                    .padding()
                
                VStack(spacing: 3){
                    Image(systemName: "cloud.sun.fill")
                        .renderingMode(.original)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 180, height: 180)
                    Text("28°")
                        .font(.system(size: 70, weight: .medium, design: .default))
                        .foregroundColor(.white)
                }
                .padding(.bottom,40)
                HStack(spacing: 25){
                    WeatherWeekView(dayOfWeek: "tue", imageName: "wind.snow",temperature:"18")
                    WeatherWeekView(dayOfWeek: "wed", imageName: "cloud.fill",temperature:"10")
                    WeatherWeekView(dayOfWeek: "thu", imageName: "snow",temperature:"12")
                    WeatherWeekView(dayOfWeek: "fri", imageName: "cloud.sun.bolt.fill",temperature:"13")
                    WeatherWeekView(dayOfWeek: "sat", imageName: "sun.max.fill", temperature: "22")
                }
               
                /// to get space for the [VStack]
                Spacer()
                
                
            }
        }
        
    }
}

#Preview {
    ContentView()
}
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
