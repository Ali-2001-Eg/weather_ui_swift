//
//  BackgroundView.swift
//  weather_ui
//
//  Created by Ali Mazen on 06/10/2025.
//

import SwiftUI
struct BackgroundView: View {
    var topColor : Color
    var bottomColor : Color
    var body: some View {
        LinearGradient(gradient:Gradient(colors: [topColor, bottomColor]),
                       startPoint:.topLeading,
                       endPoint:.bottomTrailing
        ).edgesIgnoringSafeArea(.all)
    }
}
