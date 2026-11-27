//
//  SwiftUIView.swift
//  MyApp
//
//  Created by Leonardo Cruz on 27/11/26.
//

import SwiftUI

struct SwiftUIView: View {
    
    let TextCards: String
    let ColorSquare: Color
    
    var body: some View {
        Text(TextCards)
            .buttonSquare(ColorSquare: ColorSquare)
    }
}

#Preview {
    SwiftUIView(TextCards: "0000-00", ColorSquare: .red)
}
