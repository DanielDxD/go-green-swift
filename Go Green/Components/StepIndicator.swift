//
//  StepIndicator.swift
//  Go Green
//
//  Created by Daniel Lopes on 16/09/25.
//

import SwiftUI

struct StepIndicator: View {
    
    @Namespace private var namespace
    let step: Step
    
    init(step: Step) {
        self.step = step
    }
    
    var body: some View {
        HStack(spacing: 10) {
            RoundedRectangle(cornerRadius: 30)
                .fill(step == .getStarted ? Color("Green") : Color.gray)
                .frame(maxWidth: step == .getStarted ? 80 : 50, minHeight: 20, maxHeight: 20)
                .glassEffect()
            RoundedRectangle(cornerRadius: 30)
                .fill(step == .discover ? Color("Green") : Color.gray)
                .frame(maxWidth: step == .discover ? 80 : 50, minHeight: 20, maxHeight: 20)
                .glassEffect()
            RoundedRectangle(cornerRadius: 30)
                .fill(step == .finish ? Color("Green") : Color.gray)
                .frame(maxWidth: step == .finish ? 80 : 50, minHeight: 20, maxHeight: 20)
                .glassEffect()
        }
        .padding(10)
    }
}

#Preview {
    StepIndicator(step: .getStarted)
}

