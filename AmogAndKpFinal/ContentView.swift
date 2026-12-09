//
//  ContentView.swift
//  AmogAndKpFinal
//
//  Created by AARON MOGILINSKI on 12/8/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Text("Krystian")
            Text("Porawski")
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
            MeshGradient(
                width: 3,
                height: 3,
                points: [
                    [0.0, 0.0], [0.5, 0.0], [1.0, 0.0], // Top row
                    [0.0, 0.5], [0.5, 0.5], [1.0, 0.5], // Middle row
                    [0.0, 1.0], [0.5, 1.0], [1.0, 1.0]  // Bottom row
                ],
                colors: [
                    .black,    .white, .yellow,
                    .yellow, .black,   .white,
                    .black, .white,  .yellow
                ],
                smoothsColors: true
            )
            .ignoresSafeArea()
        }
            

        
        
    }
}

#Preview {
    ContentView()
}
