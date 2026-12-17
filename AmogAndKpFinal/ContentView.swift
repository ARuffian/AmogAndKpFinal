//
//  ContentView.swift
//  AmogAndKpFinal
//
//  Created by AARON MOGILINSKI on 12/8/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ZStack {
               
                MeshGradient(
                    width: 6,
                    height: 6,
                    points: [
                        [0.0, 0.0], [0.2, 0.0], [0.4, 0.0], [0.6, 0.0], [0.8, 0.0], [1.0, 0.0],
                        [0.0, 0.2], [0.2, 0.2], [0.4, 0.2], [0.6, 0.2], [0.8, 0.2], [1.0, 0.2],
                        [0.0, 0.4], [0.2, 0.4], [0.4, 0.4], [0.6, 0.4], [0.8, 0.4], [1.0, 0.4],
                        [0.0, 0.6], [0.2, 0.6], [0.4, 0.6], [0.6, 0.6], [0.8, 0.6], [1.0, 0.6],
                        [0.0, 0.8], [0.2, 0.8], [0.4, 0.8], [0.6, 0.8], [0.8, 0.8], [1.0, 0.8],
                        [0.0, 1.0], [0.2, 1.0], [0.4, 1.0], [0.6, 1.0], [0.8, 1.0], [1.0, 1.0],
                    ],
                    colors: [
                        .blue, .blue, .blue, AppData.shared.trans1, AppData.shared.trans2, AppData.shared.trans4,
                        .blue, .blue, AppData.shared.trans1, AppData.shared.trans2, AppData.shared.trans4, AppData.shared.trans5,
                        .blue, AppData.shared.trans1, AppData.shared.trans2, AppData.shared.trans4, AppData.shared.trans5, AppData.shared.trans6,
                        AppData.shared.trans1, AppData.shared.trans2, AppData.shared.trans4, AppData.shared.trans5, AppData.shared.trans6, AppData.shared.end,
                        AppData.shared.trans2, AppData.shared.trans4, AppData.shared.trans5, AppData.shared.trans6, AppData.shared.end, AppData.shared.end,
                        AppData.shared.trans4, AppData.shared.trans5, AppData.shared.trans6, AppData.shared.end, AppData.shared.end, AppData.shared.end,
                    ],
                    smoothsColors: true,
                    colorSpace: .perceptual
                )
                .ignoresSafeArea()
                
               
                VStack(spacing: 16) {
                  
                    // space in this line below is VERY intentional, do not remove
                    Text("Aaron and Krystian's       Big Baller Casino")
                        .font(.largeTitle)
                        .fontDesign(.serif)
                        .multilineTextAlignment(.center)
                        .padding(.bottom, 50)
                    
                    NavigationLink {
                        BlackjackView()
                    } label: {
                        Text("Blackjack")
                            .font(.title2)
                            .fontDesign(.serif)
                            .frame(maxWidth: 220)
                            .padding(.vertical, 20)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.black)
                    .foregroundStyle(.white)

                    

                    NavigationLink {
                        SlotsView()
                    } label: {
                        Text("Slots")
                            .font(.title2)
                            .fontDesign(.serif)
                            .frame(maxWidth: 220)
                            .padding(.vertical, 20)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.black)
                    .foregroundStyle(.white)
                    
                    
                    NavigationLink {
                        SoulView()
                    } label: {
                        Text("Make Money")
                            .font(.title2)
                            .fontDesign(.serif)
                            .frame(maxWidth: 220)
                            .padding(.vertical, 20)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.black)
                    .foregroundStyle(.white)
                    
                }
            }
            // 3. Clears the NavigationStack's default background
            .containerBackground(.clear, for: .navigation)
        }
    }
}

#Preview {
    ContentView()
}
