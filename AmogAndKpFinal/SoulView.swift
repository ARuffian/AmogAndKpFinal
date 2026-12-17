//
//  SoulView.swift
//  AmogAndKpFinal
//
//  Created by AARON MOGILINSKI on 12/16/26.
//

import SwiftUI

struct SoulView: View {
    
    @State var backer = false
    var body: some View {
        ZStack{
            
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
                    .red, .red, .red, AppData.shared.tran1, AppData.shared.tran2, AppData.shared.tran4,
                    .red, .red, AppData.shared.tran1, AppData.shared.tran2, AppData.shared.tran4, AppData.shared.tran5,
                    .red, AppData.shared.tran1, AppData.shared.tran2, AppData.shared.tran4, AppData.shared.tran5, AppData.shared.tran6,
                    AppData.shared.tran1, AppData.shared.tran2, AppData.shared.tran4, AppData.shared.tran5, AppData.shared.tran6, AppData.shared.ends,
                    AppData.shared.tran2, AppData.shared.tran4, AppData.shared.tran5, AppData.shared.tran6, AppData.shared.ends, AppData.shared.ends,
                    AppData.shared.tran4, AppData.shared.tran5, AppData.shared.tran6, AppData.shared.ends, AppData.shared.ends, AppData.shared.ends,
                ],
                smoothsColors: true,
                colorSpace: .perceptual
            )
            .ignoresSafeArea()
            
            
            
            VStack{
                Text("Who's ready to sell their soul!!!")
                    .fontDesign(.serif)
                    .font(.largeTitle)
                    .multilineTextAlignment(.center)
                
                Button {
                    AppData.shared.playerBalance += 10000
                } label: {
                    Text("Sell My Soul for 10 grand")
                        .font(.title2)
                        .fontDesign(.serif)
                        .multilineTextAlignment(.center)
                        .padding(.vertical, 12)       // Makes the button taller
                        .frame(maxWidth: .infinity)   // Makes it span full width (or use a fixed width like 300)
                }
                .buttonStyle(.borderedProminent)
                .tint(.black)
                .foregroundStyle(.white)
                .padding(.horizontal, 24)
                
                NavigationLink {
                    FinePrintView()
                } label: {
                    Text("Fine Print")
                        .font(.system(size: 10))
                        .fontDesign(.serif)
                        
                }
                .buttonStyle(.borderedProminent)
                .tint(.black)
                .foregroundStyle(.white)
                
            }
        }
    }
}

#Preview {
    SoulView()
}
