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
            MeshGradient(
                width: 6,
                height: 6,
                points: [
                    [0.0, 0.0], [0.2, 0.0], [0.4, 0.0], [0.6, 0.0], [0.8, 0.0], [1.0, 0.0],// Top row
                    [0.0, 0.2], [0.2, 0.2], [0.4, 0.2], [0.6, 0.2], [0.8, 0.2], [1.0, 0.2], // Middle row
                    [0.0, 0.4], [0.2, 0.4], [0.4, 0.4], [0.6, 0.4], [0.8, 0.4], [1.0, 0.4],   // Bottom row
                    [0.0, 0.6], [0.2, 0.6], [0.4, 0.6], [0.6, 0.6], [0.8, 0.6], [1.0, 0.6],
                    [0.0, 0.8], [0.2, 0.8], [0.4, 0.8], [0.6, 0.8], [0.8, 0.8], [1.0, 0.8],
                    [0.0, 1.0], [0.2, 1.0], [0.4, 1.0], [0.6, 1.0], [0.8, 1.0], [1.0, 1.0],
                ],
                colors: [
                    .blue, .blue, .blue, AppData.shared.trans1, AppData.shared.trans2, .black,
                    .blue, .blue, AppData.shared.trans1, AppData.shared.trans2, .black, .black,
                    .blue, AppData.shared.trans1, AppData.shared.trans2, .black, .black, .black,
                    AppData.shared.trans1, AppData.shared.trans2, .black, .black, .black, .cyan,
                    AppData.shared.trans2, .black, .black, .black, .cyan, .cyan,
                    .black, .black, .black, .cyan, .cyan, .cyan,
                ],
                smoothsColors: true,
                    colorSpace: .perceptual
            )
            .ignoresSafeArea()
            
            
        }
            

        
        
    }
}

#Preview {
    ContentView()
}
