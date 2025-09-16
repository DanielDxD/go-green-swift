//
//  ButtonView.swift
//  Go Green
//
//  Created by Daniel Lopes on 16/09/25.
//

import SwiftUI

struct ButtonView: View {
    var title: String
    var action: () -> Void
    
    var body: some View {
        Button(action: action, label: {
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
                .padding(.horizontal, 45)
                .padding(.vertical, 18)
                .background(Color("Green"))
                .cornerRadius(30)
                .shadow(color: Color.black.opacity(0.15), radius: 8, x: 0, y: 4)
                .glassEffect()
        })
    }
}

#Preview {
    ButtonView(title: "Click here", action: {})
}
