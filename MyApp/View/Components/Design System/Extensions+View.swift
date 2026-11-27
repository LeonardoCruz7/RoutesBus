//
//  Extensions+View.swift
//  MyApp
//
//  Created by Leonardo Cruz on 27/11/26.
//

import SwiftUI

extension View{
    
    func buttonSquare(ColorSquare: Color) -> some View{
        self
            .foregroundStyle(.white)
            .font(.system(size: 16))
            .bold()
            .padding(11)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .foregroundStyle(ColorSquare)
            )
    }
    
    
}
