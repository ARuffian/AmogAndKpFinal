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
                width: 3,
                height: 3,
                points: [
                    [0.0, 0.0], [0.5, 0.0], [1.0, 0.0], // Top row
                    [0.0, 0.5], [0.5, 0.5], [1.0, 0.5], // Middle row
                    [0.0, 1.0], [0.5, 1.0], [1.0, 1.0]  // Bottom row
                ],
                colors: [
                    .black,    .black, .black,
                    AppData.shared.trans2, AppData.shared.trans1,   AppData.shared.trans2,
                    AppData.shared.offYellow, AppData.shared.offYellow,  AppData.shared.offYellow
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
