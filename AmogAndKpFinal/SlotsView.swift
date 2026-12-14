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
    
    @State private var credits = 100
    @State private var message = "INSERT CREDIT"
    
    
    var body: some View {
        
        VStack(spacing: 25) { //1
            
            Text("KP and AM's Lucky Casino")
                .font(.largeTitle)
                .bold()
                .foregroundStyle(.yellow)
            
            VStack(spacing: 5){ //2
                
                Text("Credits")
                    .font(.headline)
                    .foregroundStyle(.white)
                
                Text("\(credits)")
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
            
            Button{
                
                spin()
                
            } label: {
                
                Text("Spin")
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.red)
                    .clipShape(RoundedRectangle(cornerRadius: 15))
            }
            
            .disabled(credits < 5)
            
            Button("Reset Game"){
                
                credits = 100
                message = "INSERT CREDIT"
            }
            .foregroundStyle(.white)
            
            Text("Each spin costs 5 credits")
                .font(.caption)
                .foregroundStyle(.white)
            
        }
        .padding()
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
        
        if credits < 5 {
            message = "Not Enough Credits"
            return
            
        }
        
        credits -= 5
        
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
            
            credits += 2000
            message = "7's Jackpot! +2000"
    }
        
        else if first == second && second == third {
            
            credits += 100
            message = "Triple Match! +100"
            
        }
        
        else if first == second || first == third || second == third{
         credits += 25
            message = "Double Match! +25"
        }
        else if (first == "amog" || first == "david1" || first == "david2") &&
                (second == "amog" || second == "david1" || second == "david2") &&
                (third == "amog" || third == "david1" || third == "david2") {

            credits += 300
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
