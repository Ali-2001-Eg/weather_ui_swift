//
//  CustomButton.swift
//  weather_ui
//
//  Created by Ali Mazen on 06/10/2025.
//

import SwiftUI

struct CustomButton : View {
    var onTap : ()->Void
    var label : String
    var backgroundColor : Color
    var textColor : Color = .blue
    var cornerRadius : CGFloat

    var body: some View {
        Button{
            onTap()
            }
            label: {
            Text(label)
                    .frame(width: 280,height: 50,)
                    .background(backgroundColor)
                    .foregroundColor(textColor)
                    .font(.system(size: 20,weight: .bold,design: .default))
                    .cornerRadius(cornerRadius)

                    
            }
    }
}
