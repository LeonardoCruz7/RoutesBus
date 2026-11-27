//
//  Extensions+View.swift
//  MyApp
//
//  Created by Leonardo Cruz on 27/11/26.
//

import SwiftUI

extension View{
    
    func buttonSquare(){
        self
            .padding(11)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .foregroundStyle(Color.square)
            )
    }
}
