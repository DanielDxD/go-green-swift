//
//  DiscoverPage.swift
//  Go Green
//
//  Created by Daniel Lopes on 16/09/25.
//

import SwiftUI

struct DiscoverPage: View {
    @Binding var path: NavigationPath
    
    var body: some View {
        ZStack {
            Color("LightGreen")
                .ignoresSafeArea(.all)
            VStack(alignment: .center) {
                
                Spacer()
                
                Image("plant-1")
                    .padding(.bottom, 60)
                
                Text("Discover Your Type Of Plant")
                    .font(.largeTitle.bold())
                    .foregroundColor(Color("Green"))
                    .multilineTextAlignment(.center)
                Text("Tips N Tricks to grow a\nhealthy plant")
                    .foregroundColor(Color("Green"))
                    .font(.title3)
                    .padding(.top, 15)
                    .padding(.bottom, 30)
                    .multilineTextAlignment(.center)

                HStack {
                    Spacer()
                    
                    ButtonView(title:"Continue", action: {
                        path.append(Step.finish)
                    })
                }
                .padding(.trailing, 30)
                .padding(.top, 40)
                
                Spacer()
                
                StepIndicator(step: .discover)
            }
            .padding(.horizontal, 20)
        }
    }
}

#Preview {
    @Previewable @State var path: NavigationPath = .init()
    
    DiscoverPage(path: $path)
}
