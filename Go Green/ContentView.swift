//
//  ContentView.swift
//  Go Green
//
//  Created by Daniel Lopes on 16/09/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var path = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $path) {
            GetStartedPage(path: $path)
                .navigationDestination(for: Step.self) { value in
                    switch value {
                    case .getStarted:
                        GetStartedPage(path: $path)
                    case .discover:
                        DiscoverPage(path:$path)
                    case .finish:
                        FinishPage(path: $path)
                    }
                }
        }
    }
}

#Preview {
    ContentView()
}
