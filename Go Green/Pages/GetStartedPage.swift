//
//  GetStartedPage.swift
//  Go Green
//
//  Created by Daniel Lopes on 16/09/25.
//

import SwiftUI

struct GetStartedPage: View {
    @Binding var path: NavigationPath
    
    var body: some View {
        ZStack {
            Image("onboarding")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea(edges: .all)
            
            VStack {
                HStack {
                    Text("Welcome")
                        .font(.system(size: 48, weight: .bold))
                        .foregroundColor(Color("Green"))
                    
                    Spacer()
                }
                .padding(.top, 40)
                .padding(.leading, 20)
                
                HStack {
                    Text("we're glad that\nyou are here")
                        .foregroundColor(Color("Green"))
                        .font(.title2)
                    
                    Spacer()
                }
                .padding(.top, 20)
                .padding(.leading, 20)
                
                Spacer()
                
                ButtonView(title: "Let's get started", action: {
                    path.append(Step.discover)
                })
                    .padding(.bottom, 40)
                
                StepIndicator(step: .getStarted)
                    .padding(.bottom, 20)
                    .padding(.horizontal, 30)
            }
        }
    }
}

#Preview {
    @Previewable @State var path: NavigationPath = .init()
    GetStartedPage(path: $path)
}
