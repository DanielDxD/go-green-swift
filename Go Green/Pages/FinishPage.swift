//
//  FinishPage.swift
//  Go Green
//
//  Created by Daniel Lopes on 16/09/25.
//

import SwiftUI

struct FinishPage: View {
    @Binding var path: NavigationPath
    
    var body: some View {
        ZStack {
            Color("LightGreen")
                .ignoresSafeArea(.all)
            VStack(alignment: .center) {
                
                Spacer()
                
                Image("plant-2")
                
                Text("Connect With Other Plant Lovers")
                    .font(.largeTitle.bold())
                    .foregroundColor(Color("Green"))
                    .multilineTextAlignment(.center)
                Text("Join A Community")
                    .foregroundColor(Color("Green"))
                    .font(.title3)
                    .padding(.top, 15)
                    .padding(.bottom, 30)
                    .multilineTextAlignment(.center)

                HStack {
                    Spacer()
                    
                    ButtonView(title:"Create Account", action: {})
                }
                .padding(.trailing, 30)
                .padding(.top, 40)
                
                Spacer()
                
                StepIndicator(step: .finish)
            }
            .padding(.horizontal, 20)
        }
    }
}

#Preview {
    @Previewable @State var path: NavigationPath = .init()
    
    FinishPage(path: $path)
}
