//
//  SlotsView.swift
//  AmogAndKpFinal
//
//  Created by AARON MOGILINSKI on 12/8/26.
//

import SwiftUI

struct SlotsView: View {
    
    @State private var slot1 = ImageGenerator()
    @State private var slot2 = ImageGenerator()
    @State private var slot3 = ImageGenerator()
    
    // @State private var credits = 100
    @State private var message = "INSERT CREDIT"
    
    @State var alerter = false
    
    var body: some View {
        ZStack {
            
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
            VStack(spacing: 25) { //1
                
                Text("KP and Mogs' Lucky Slots")
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(.yellow)
                    .multilineTextAlignment(.center)
                
                VStack(spacing: 5){ //2
                    
                    Text("Credits")
                        .font(.headline)
                        .foregroundStyle(.white)
                    
                    Text("\(AppData.shared.playerBalance)")
                        .font(.system(size: 40, weight: .bold))
                        .foregroundStyle(.yellow)
                }//end of Vstack 2
                
                .frame(maxWidth: .infinity)
                .padding()
                .background(.black)
                .clipShape(RoundedRectangle(cornerRadius: 15))
                .overlay {
                    RoundedRectangle(cornerRadius: 15)
                        .stroke(.yellow, lineWidth: 3)
                }
                
                VStack(spacing: 20){ //3
                    
                    Text("Jackpot")
                        .font(.title)
                        .bold()
                        .foregroundStyle(.yellow)
                    
                    HStack(spacing: 10){
                        
                        slotImage(imageName: slot1.currentImage)
                        slotImage(imageName: slot2.currentImage)
                        slotImage(imageName: slot3.currentImage)
                        
                    }//end of HStack
                    
                    Text(message)
                        .font(.headline)
                        .bold()
                        .foregroundStyle(.yellow)
                        .frame(height: 30)
                }//end of VStack 3
                .padding(20)
                .background(LinearGradient(colors: [.gray, .black, .gray], startPoint: .topLeading, endPoint: .bottomTrailing))
                
                .clipShape(RoundedRectangle(cornerRadius: 25)).overlay {
                    RoundedRectangle(cornerRadius: 25).stroke(.yellow, lineWidth: 5)
                    
                }
                
                
                
                Button("Spin"){
                    if(AppData.shared.playerBalance < 50){
                        alerter = true
                    }
                    spin()
                }
                .font(.largeTitle)
                .bold()
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(.red)
                .clipShape(RoundedRectangle(cornerRadius: 15))
                //.disabled(AppData.shared.playerBalance < 50)
                .alert("You do not have enough money", isPresented: $alerter){
                    
                    
                } message: {
                    Text("Sell your soul or smth")
                }
                
                
                Text("Each spin costs 50 credits")
                    .font(.caption)
                    .foregroundStyle(.white)
                
            }
            .padding()
            
        }
        
        
        
        
        
    }
    
    func slotImage(imageName: String) -> some View{
        
        Image(imageName)
            .resizable()
            .scaledToFit()
            .frame(width: 85, height: 100)
            .padding(5)
            .backgroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay{
                RoundedRectangle(cornerRadius: 10)
                    .stroke(.yellow, lineWidth: 3)
                
            }
    }
    
    func spin() {
        
        if AppData.shared.playerBalance < 50 {
            message = "Not Enough Credits"
            return
            
        }
        
        AppData.shared.playerBalance -= 50
        
        slot1.pickRandomImage()
        slot2.pickRandomImage()
        slot3.pickRandomImage()
        
        checkResults()
        
    }
        
    func checkResults() {
     
        let first = slot1.currentImage
        let second = slot2.currentImage
        let third = slot3.currentImage
        
        if first == "7" && second == "7" && third == "7" {
            
            AppData.shared.playerBalance += 2000
            message = "7's Jackpot! +2000"
    }
        
        else if first == second && second == third {
            
            AppData.shared.playerBalance += 100
            message = "Triple Match! +100"
            
        }
        
        else if first == second || first == third || second == third{
            AppData.shared.playerBalance += 50
            message = "Double Match! +50"
        }
        else if (first == "amog" || first == "david1" || first == "david2") &&
                (second == "amog" || second == "david1" || second == "david2") &&
                (third == "amog" || third == "david1" || third == "david2") {

            AppData.shared.playerBalance += 300
            message = "Secret Jackpot! +300"
        }
        
        else{
            
            message = "No Match! +0"
            
        }
        }
        }
    
#Preview {
    SlotsView()
}
