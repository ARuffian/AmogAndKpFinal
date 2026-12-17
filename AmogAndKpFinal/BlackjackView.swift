import SwiftUI

struct BlackjackView: View {
    
    @State var deckOfCards = [Card(suit: "Hearts", number: 1, image: "aceOfHearts"),
                       Card(suit: "Hearts", number: 2, image: "2OfHearts"),
                       Card(suit: "Hearts", number: 3, image: "3OfHearts"),
                       Card(suit: "Hearts", number: 4, image: "4OfHearts"),
                       Card(suit: "Hearts", number: 5, image: "5OfHearts"),
                       Card(suit: "Hearts", number: 6, image: "6OfHearts"),
                       Card(suit: "Hearts", number: 7, image: "7OfHearts"),
                       Card(suit: "Hearts", number: 8, image: "8OfHearts"),
                       Card(suit: "Hearts", number: 9, image: "9OfHearts"),
                       Card(suit: "Hearts", number: 10, image: "10OfHearts"),
                       Card(suit: "Hearts", number: 10, image: "jackOfHearts"),
                       Card(suit: "Hearts", number: 10, image: "queenOfHearts"),
                       Card(suit: "Hearts", number: 10, image: "kingOfHearts"),
                       
                       Card(suit: "Spades", number: 1, image: "aceOfSpades"),
                       Card(suit: "Spades", number: 2, image: "2OfSpades"),
                       Card(suit: "Spades", number: 3, image: "3OfSpades"),
                       Card(suit: "Spades", number: 4, image: "4OfSpades"),
                       Card(suit: "Spades", number: 5, image: "5OfSpades"),
                       Card(suit: "Spades", number: 6, image: "6OfSpades"),
                       Card(suit: "Spades", number: 7, image: "7OfSpades"),
                       Card(suit: "Spades", number: 8, image: "8OfSpades"),
                       Card(suit: "Spades", number: 9, image: "9OfSpades"),
                       Card(suit: "Spades", number: 10, image: "10OfSpades"),
                       Card(suit: "Spades", number: 10, image: "jackOfSpades"),
                       Card(suit: "Spades", number: 10, image: "queenOfSpades"),
                       Card(suit: "Spades", number: 10, image: "kingOfSpades"),
                       
                       Card(suit: "Diamonds", number: 1, image: "aceOfDiamonds"),
                       Card(suit: "Diamonds", number: 2, image: "2OfDiamonds"),
                       Card(suit: "Diamonds", number: 3, image: "3OfDiamonds"),
                       Card(suit: "Diamonds", number: 4, image: "4OfDiamonds"),
                       Card(suit: "Diamonds", number: 5, image: "5OfDiamonds"),
                       Card(suit: "Diamonds", number: 6, image: "6OfDiamonds"),
                       Card(suit: "Diamonds", number: 7, image: "7OfDiamonds"),
                       Card(suit: "Diamonds", number: 8, image: "8OfDiamonds"),
                       Card(suit: "Diamonds", number: 9, image: "9OfDiamonds"),
                       Card(suit: "Diamonds", number: 10, image: "10OfDiamonds"),
                       Card(suit: "Diamonds", number: 10, image: "jackOfDiamonds"),
                       Card(suit: "Diamonds", number: 10, image: "queenOfDiamonds"),
                       Card(suit: "Diamonds", number: 10, image: "kingOfDiamonds"),
                       
                       Card(suit: "Clubs", number: 1, image: "aceOfClubs"),
                       Card(suit: "Clubs", number: 2, image: "2OfClubs"),
                       Card(suit: "Clubs", number: 3, image: "3OfClubs"),
                       Card(suit: "Clubs", number: 4, image: "4OfClubs"),
                       Card(suit: "Clubs", number: 5, image: "5OfClubs"),
                       Card(suit: "Clubs", number: 6, image: "6OfClubs"),
                       Card(suit: "Clubs", number: 7, image: "7OfClubs"),
                       Card(suit: "Clubs", number: 8, image: "8OfClubs"),
                       Card(suit: "Clubs", number: 9, image: "9OfClubs"),
                       Card(suit: "Clubs", number: 10, image: "10OfClubs"),
                       Card(suit: "Clubs", number: 10, image: "jackOfClubs"),
                       Card(suit: "Clubs", number: 10, image: "queenOfClubs"),
                       Card(suit: "Clubs", number: 10, image: "kingOfClubs"),
    ]
    
    @State var playerHand: [Card] = []
    
    @State var dealerHand: [Card] = []
 
    @State var playerTotal = 0
    
    @State var dealerTotal = 0
    
    @State var playerBet = 0
    
    @State var showingAlert = false
    
    @State var showingAlert1 = false
    
    @State var showingAlert2 = false
    
    @State var showingAlert3 = false
    
    @State var showingAlert4 = false
    
    //@State var playerBalance = 500
    
    @State var dealing = true
    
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
            VStack{
                Text("Blackjack")
                    .fontDesign(.serif)
                    .font(.largeTitle)
                Text("Balance : \(AppData.shared.playerBalance)")
                    .fontDesign(.serif)
                
                Text("Place Bet")
                    .fontDesign(.serif)
                    .foregroundStyle(.black)
                HStack{
                    Button("-10"){
                        playerBet -= 10
                        if(playerBet < 0){
                            playerBet = 0
                        }
                        if(playerBet > AppData.shared.playerBalance){
                            playerBet = AppData.shared.playerBalance
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.black)
                    
                    Button("-5"){
                        playerBet -= 5
                        if(playerBet < 0){
                            playerBet = 0
                        }
                        if(playerBet > AppData.shared.playerBalance){
                            playerBet = AppData.shared.playerBalance
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.black)
                    Button("-1"){
                        playerBet -= 1
                        if(playerBet < 0){
                            playerBet = 0
                        }
                        if(playerBet > AppData.shared.playerBalance){
                            playerBet = AppData.shared.playerBalance
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.black)
                    Button("+1"){
                        playerBet += 1
                        if(playerBet > AppData.shared.playerBalance){
                            playerBet = AppData.shared.playerBalance
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.black)
                    Button("+5"){
                        playerBet += 5
                        if(playerBet > AppData.shared.playerBalance){
                            playerBet = AppData.shared.playerBalance
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.black)
                    Button("+10"){
                        playerBet += 10
                        if(playerBet > AppData.shared.playerBalance){
                            playerBet = AppData.shared.playerBalance
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.black)
                    Button("All In"){
                        playerBet = AppData.shared.playerBalance
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.black)
                }
                Text("Current Bet: \(playerBet)")
                
                Button("Start Game"){
                    if(playerBet == 0){
                        showingAlert4 = true
                    }
                    else{
                        let rando = Int.random(in: 0..<deckOfCards.count)
                        let removedCard = deckOfCards.remove(at: rando)
                        playerHand.append(removedCard)
                        playerTotal += removedCard.number
                        let rando1 = Int.random(in: 0..<deckOfCards.count)
                        let removedCard1 = deckOfCards.remove(at: rando1)
                        dealerHand.append(removedCard1)
                        dealerTotal += removedCard1.number
                        let rando2 = Int.random(in: 0..<deckOfCards.count)
                        let removedCard2 = deckOfCards.remove(at: rando2)
                        playerHand.append(removedCard2)
                        playerTotal += removedCard2.number
                        let rando3 = Int.random(in: 0..<deckOfCards.count)
                        let removedCard3 = deckOfCards.remove(at: rando3)
                        dealerHand.append(removedCard3)
                        dealerTotal += removedCard3.number
                        AppData.shared.playerBalance -= playerBet
                    }
                }
                .buttonStyle(.borderedProminent)
                .tint(.black)
                .alert("You gotta bet something", isPresented: $showingAlert4){
                    
                    
                } message: {
                    Text("Brokie")
                }
                Spacer(minLength: 100)
                
                Text("Dealer Hand")
                HStack{
                    ForEach(dealerHand) { card in
                        Image(card.image)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 70, height: 100)
                    }
                }
                Text("Dealer Total \(dealerTotal)")
                Spacer(minLength: 80)
                    .fontDesign(.serif)
                
                ScrollView {
                    VStack(spacing: 20) {
                        Text("Card Total: \(playerTotal)")
                        HStack{
                            Button("Hit") {
                                guard !deckOfCards.isEmpty else { return }
                                let rando = Int.random(in: 0..<deckOfCards.count)
                                let removedCard = deckOfCards.remove(at: rando)
                                playerHand.append(removedCard)
                                playerTotal += removedCard.number
                                if(playerTotal == 21){
                                    let intTemp = Int(1.5*Double(playerBet))
                                    AppData.shared.playerBalance += playerBet + intTemp
                                    bustOrWin()
                                    showingAlert1 = true
                                }
                                if(playerTotal > 21){
                                    bustOrWin()
                                    showingAlert = true
                                    playerBet = 0
                                }
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.black)
                            .alert("21!!!!", isPresented: $showingAlert1){
                                
                                
                            } message: {
                                Text("You Win!!!")
                            }
                            .alert("Busted Everywhere!!!!!", isPresented: $showingAlert) {
                                
                            } message: {
                                Text("You lose. Good Day.")
                            }
                            
                            Button("Stand") {
                                
                                while(dealerTotal < 17) {
                                    let rando1 = Int.random(in: 0..<deckOfCards.count)
                                    let removedCard1 = deckOfCards.remove(at: rando1)
                                    dealerHand.append(removedCard1)
                                    dealerTotal += removedCard1.number
                                }
                                if(dealerTotal > 21) {
                                    let intTemp = Int(1.5 * Double(playerBet))
                                    AppData.shared.playerBalance += playerBet + intTemp
                                    bustOrWin()
                                    showingAlert3 = true
                                } else if(dealerTotal >= playerTotal) {
                                    dealing = false
                                    bustOrWin()
                                    showingAlert2 = true
                                } else {
                                    let intTemp = Int(1.5 * Double(playerBet))
                                    AppData.shared.playerBalance += playerBet + intTemp
                                    bustOrWin()
                                    showingAlert3 = true
                                }
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.black)
                            .alert("Dealer Wins", isPresented: $showingAlert2) {
                                
                            } message: {
                                Text("You lose. Good Day.")
                            }
                            .alert("You Win!!!!!", isPresented: $showingAlert3) {
                                
                            } message: {
                                Text("Enjoy your winnings.")
                            }
                            
                            
                        }
                        
                        
                        
                        HStack{
                            ForEach(playerHand) { card in
                                Image(card.image)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 70, height: 100)
                            }
                        }
                        
                        
                        
                      
                       
                    }
                    .padding()
                }
                
            }
            
            
            
            
            
        }
        
        
        
        
        
    }
    func bustOrWin(){
        playerHand = []
        dealerHand = []
        playerTotal = 0
        dealerTotal = 0
        playerBet = 0
        deckOfCards = [
            Card(suit: "Hearts", number: 1, image: "aceOfHearts"),
            Card(suit: "Hearts", number: 2, image: "2OfHearts"),
            Card(suit: "Hearts", number: 3, image: "3OfHearts"),
            Card(suit: "Hearts", number: 4, image: "4OfHearts"),
            Card(suit: "Hearts", number: 5, image: "5OfHearts"),
            Card(suit: "Hearts", number: 6, image: "6OfHearts"),
            Card(suit: "Hearts", number: 7, image: "7OfHearts"),
            Card(suit: "Hearts", number: 8, image: "8OfHearts"),
            Card(suit: "Hearts", number: 9, image: "9OfHearts"),
            Card(suit: "Hearts", number: 10, image: "10OfHearts"),
            Card(suit: "Hearts", number: 10, image: "jackOfHearts"),
            Card(suit: "Hearts", number: 10, image: "queenOfHearts"),
            Card(suit: "Hearts", number: 10, image: "kingOfHearts"),
            
            Card(suit: "Spades", number: 1, image: "aceOfSpades"),
            Card(suit: "Spades", number: 2, image: "2OfSpades"),
            Card(suit: "Spades", number: 3, image: "3OfSpades"),
            Card(suit: "Spades", number: 4, image: "4OfSpades"),
            Card(suit: "Spades", number: 5, image: "5OfSpades"),
            Card(suit: "Spades", number: 6, image: "6OfSpades"),
            Card(suit: "Spades", number: 7, image: "7OfSpades"),
            Card(suit: "Spades", number: 8, image: "8OfSpades"),
            Card(suit: "Spades", number: 9, image: "9OfSpades"),
            Card(suit: "Spades", number: 10, image: "10OfSpades"),
            Card(suit: "Spades", number: 10, image: "jackOfSpades"),
            Card(suit: "Spades", number: 10, image: "queenOfSpades"),
            Card(suit: "Spades", number: 10, image: "kingOfSpades"),
            
            Card(suit: "Diamonds", number: 1, image: "aceOfDiamonds"),
            Card(suit: "Diamonds", number: 2, image: "2OfDiamonds"),
            Card(suit: "Diamonds", number: 3, image: "3OfDiamonds"),
            Card(suit: "Diamonds", number: 4, image: "4OfDiamonds"),
            Card(suit: "Diamonds", number: 5, image: "5OfDiamonds"),
            Card(suit: "Diamonds", number: 6, image: "6OfDiamonds"),
            Card(suit: "Diamonds", number: 7, image: "7OfDiamonds"),
            Card(suit: "Diamonds", number: 8, image: "8OfDiamonds"),
            Card(suit: "Diamonds", number: 9, image: "9OfDiamonds"),
            Card(suit: "Diamonds", number: 10, image: "10OfDiamonds"),
            Card(suit: "Diamonds", number: 10, image: "jackOfDiamonds"),
            Card(suit: "Diamonds", number: 10, image: "queenOfDiamonds"),
            Card(suit: "Diamonds", number: 10, image: "kingOfDiamonds"),
            
            Card(suit: "Clubs", number: 1, image: "aceOfClubs"),
            Card(suit: "Clubs", number: 2, image: "2OfClubs"),
            Card(suit: "Clubs", number: 3, image: "3OfClubs"),
            Card(suit: "Clubs", number: 4, image: "4OfClubs"),
            Card(suit: "Clubs", number: 5, image: "5OfClubs"),
            Card(suit: "Clubs", number: 6, image: "6OfClubs"),
            Card(suit: "Clubs", number: 7, image: "7OfClubs"),
            Card(suit: "Clubs", number: 8, image: "8OfClubs"),
            Card(suit: "Clubs", number: 9, image: "9OfClubs"),
            Card(suit: "Clubs", number: 10, image: "10OfClubs"),
            Card(suit: "Clubs", number: 10, image: "jackOfClubs"),
            Card(suit: "Clubs", number: 10, image: "queenOfClubs"),
            Card(suit: "Clubs", number: 10, image: "kingOfClubs"),
        ]
        
    }
    
    
    
    
    
}

#Preview {
    BlackjackView()
}
