//
//  BlackjackView.swift
//  AmogAndKpFinal
//
//  Created by AARON MOGILINSKI on 12/8/26.
//

import SwiftUI

struct BlackjackView: View {
    
    @State var deckOfCards = [Card(suit: "Hearts", number: 1, image: "aceOfHearts"),
                       Card(suit: "Hearts", number: 2, image: "2ofHearts"),
                       Card(suit: "Hearts", number: 3, image: "3ofHearts"),
                       Card(suit: "Hearts", number: 4, image: "4ofHearts"),
                       Card(suit: "Hearts", number: 5, image: "5ofHearts"),
                       Card(suit: "Hearts", number: 6, image: "6ofHearts"),
                       Card(suit: "Hearts", number: 7, image: "7ofHearts"),
                       Card(suit: "Hearts", number: 8, image: "8ofHearts"),
                       Card(suit: "Hearts", number: 9, image: "9ofHearts"),
                       Card(suit: "Hearts", number: 10, image: "10ofHearts"),
                       Card(suit: "Hearts", number: 11, image: "jackOfHearts"),
                       Card(suit: "Hearts", number: 12, image: "queenOfHearts"),
                       Card(suit: "Hearts", number: 13, image: "kingOfHearts"),
                       
                       Card(suit: "Spades", number: 1, image: "aceOfSpades"),
                       Card(suit: "Spades", number: 2, image: "2ofSpades"),
                       Card(suit: "Spades", number: 3, image: "3ofSpades"),
                       Card(suit: "Spades", number: 4, image: "4ofSpades"),
                       Card(suit: "Spades", number: 5, image: "5ofSpades"),
                       Card(suit: "Spades", number: 6, image: "6ofSpades"),
                       Card(suit: "Spades", number: 7, image: "7ofSpades"),
                       Card(suit: "Spades", number: 8, image: "8ofSpades"),
                       Card(suit: "Spades", number: 9, image: "9ofSpades"),
                       Card(suit: "Spades", number: 10, image: "10ofSpades"),
                       Card(suit: "Spades", number: 11, image: "jackOfSpades"),
                       Card(suit: "Spades", number: 12, image: "queenOfSpades"),
                       Card(suit: "Spades", number: 13, image: "kingOfSpades"),
                       
                       Card(suit: "Diamonds", number: 1, image: "aceOfDiamonds"),
                       Card(suit: "Diamonds", number: 2, image: "2ofDiamonds"),
                       Card(suit: "Diamonds", number: 3, image: "3ofDiamonds"),
                       Card(suit: "Diamonds", number: 4, image: "4ofDiamonds"),
                       Card(suit: "Diamonds", number: 5, image: "5ofDiamonds"),
                       Card(suit: "Diamonds", number: 6, image: "6ofDiamonds"),
                       Card(suit: "Diamonds", number: 7, image: "7ofDiamonds"),
                       Card(suit: "Diamonds", number: 8, image: "8ofDiamonds"),
                       Card(suit: "Diamonds", number: 9, image: "9ofDiamonds"),
                       Card(suit: "Diamonds", number: 10, image: "10ofDiamonds"),
                       Card(suit: "Diamonds", number: 11, image: "jackOfDiamonds"),
                       Card(suit: "Diamonds", number: 12, image: "queenOfDiamonds"),
                       Card(suit: "Diamonds", number: 13, image: "kingOfDiamonds"),
                       
                       Card(suit: "Clubs", number: 1, image: "aceOfClubs"),
                       Card(suit: "Clubs", number: 2, image: "2ofClubs"),
                       Card(suit: "Clubs", number: 3, image: "3ofClubs"),
                       Card(suit: "Clubs", number: 4, image: "4ofClubs"),
                       Card(suit: "Clubs", number: 5, image: "5ofClubs"),
                       Card(suit: "Clubs", number: 6, image: "6ofClubs"),
                       Card(suit: "Clubs", number: 7, image: "7ofClubs"),
                       Card(suit: "Clubs", number: 8, image: "8ofClubs"),
                       Card(suit: "Clubs", number: 9, image: "9ofClubs"),
                       Card(suit: "Clubs", number: 10, image: "10ofClubs"),
                       Card(suit: "Clubs", number: 11, image: "jackOfClubs"),
                       Card(suit: "Clubs", number: 12, image: "queenOfClubs"),
                       Card(suit: "Clubs", number: 13, image: "kingOfClubs"),
    ]
    
    @State var playerHand: [Card] = []
    
    var body: some View {
        ScrollView{
        VStack{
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
            
            
            Button("Hit"){
                let randomIndex = Int.random(in: 0..<deckOfCards.count)
                
                let removedCard = deckOfCards.remove(at: randomIndex)
                
                playerHand.append(removedCard)
            }
            
            ForEach(playerHand){ card in
                Text(card.suit)
            }
            
            Button("Rebuild Deck"){
                playerHand = []
                deckOfCards = [Card(suit: "Hearts", number: 1, image: "aceOfHearts"),
                               Card(suit: "Hearts", number: 2, image: "2ofHearts"),
                               Card(suit: "Hearts", number: 3, image: "3ofHearts"),
                               Card(suit: "Hearts", number: 4, image: "4ofHearts"),
                               Card(suit: "Hearts", number: 5, image: "5ofHearts"),
                               Card(suit: "Hearts", number: 6, image: "6ofHearts"),
                               Card(suit: "Hearts", number: 7, image: "7ofHearts"),
                               Card(suit: "Hearts", number: 8, image: "8ofHearts"),
                               Card(suit: "Hearts", number: 9, image: "9ofHearts"),
                               Card(suit: "Hearts", number: 10, image: "10ofHearts"),
                               Card(suit: "Hearts", number: 11, image: "jackOfHearts"),
                               Card(suit: "Hearts", number: 12, image: "queenOfHearts"),
                               Card(suit: "Hearts", number: 13, image: "kingOfHearts"),
                               
                               Card(suit: "Spades", number: 1, image: "aceOfSpades"),
                               Card(suit: "Spades", number: 2, image: "2ofSpades"),
                               Card(suit: "Spades", number: 3, image: "3ofSpades"),
                               Card(suit: "Spades", number: 4, image: "4ofSpades"),
                               Card(suit: "Spades", number: 5, image: "5ofSpades"),
                               Card(suit: "Spades", number: 6, image: "6ofSpades"),
                               Card(suit: "Spades", number: 7, image: "7ofSpades"),
                               Card(suit: "Spades", number: 8, image: "8ofSpades"),
                               Card(suit: "Spades", number: 9, image: "9ofSpades"),
                               Card(suit: "Spades", number: 10, image: "10ofSpades"),
                               Card(suit: "Spades", number: 11, image: "jackOfSpades"),
                               Card(suit: "Spades", number: 12, image: "queenOfSpades"),
                               Card(suit: "Spades", number: 13, image: "kingOfSpades"),
                               
                               Card(suit: "Diamonds", number: 1, image: "aceOfDiamonds"),
                               Card(suit: "Diamonds", number: 2, image: "2ofDiamonds"),
                               Card(suit: "Diamonds", number: 3, image: "3ofDiamonds"),
                               Card(suit: "Diamonds", number: 4, image: "4ofDiamonds"),
                               Card(suit: "Diamonds", number: 5, image: "5ofDiamonds"),
                               Card(suit: "Diamonds", number: 6, image: "6ofDiamonds"),
                               Card(suit: "Diamonds", number: 7, image: "7ofDiamonds"),
                               Card(suit: "Diamonds", number: 8, image: "8ofDiamonds"),
                               Card(suit: "Diamonds", number: 9, image: "9ofDiamonds"),
                               Card(suit: "Diamonds", number: 10, image: "10ofDiamonds"),
                               Card(suit: "Diamonds", number: 11, image: "jackOfDiamonds"),
                               Card(suit: "Diamonds", number: 12, image: "queenOfDiamonds"),
                               Card(suit: "Diamonds", number: 13, image: "kingOfDiamonds"),
                               
                               Card(suit: "Clubs", number: 1, image: "aceOfClubs"),
                               Card(suit: "Clubs", number: 2, image: "2ofClubs"),
                               Card(suit: "Clubs", number: 3, image: "3ofClubs"),
                               Card(suit: "Clubs", number: 4, image: "4ofClubs"),
                               Card(suit: "Clubs", number: 5, image: "5ofClubs"),
                               Card(suit: "Clubs", number: 6, image: "6ofClubs"),
                               Card(suit: "Clubs", number: 7, image: "7ofClubs"),
                               Card(suit: "Clubs", number: 8, image: "8ofClubs"),
                               Card(suit: "Clubs", number: 9, image: "9ofClubs"),
                               Card(suit: "Clubs", number: 10, image: "10ofClubs"),
                               Card(suit: "Clubs", number: 11, image: "jackOfClubs"),
                               Card(suit: "Clubs", number: 12, image: "queenOfClubs"),
                               Card(suit: "Clubs", number: 13, image: "kingOfClubs"),
                ]
                
            }
        }
    }
    }
    
}

#Preview {
    BlackjackView()
}
