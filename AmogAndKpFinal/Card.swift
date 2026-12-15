//
//  Card.swift
//  AmogAndKpFinal
//
//  Created by AARON MOGILINSKI on 12/14/26.
//

import Foundation

class Card: Identifiable {
    var suit = ""
    var number = 0
    var image = ""
    
    init(suit: String = "", number: Int = 0, image: String = "") {
        self.suit = suit
        self.number = number
        self.image = image
    }
}
