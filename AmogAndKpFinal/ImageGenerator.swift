//
//  ImageGenerator.swift
//  AmogAndKpFinal
//
//  Created by KRYSTIAN PORAWSKI on 12/11/26.
//

import SwiftUI

@Observable
class ImageGenerator {
    
    private let imageNames: [String] = ["lemon", "cherries", "watermelon", "7", "david1", "david2", "amog"]
    
    var currentImage = ""
    
    init(){
        pickRandomImage()
    }
    
    func pickRandomImage(){
        
        let availableImages = imageNames.filter {$0 != currentImage}
        currentImage = availableImages.randomElement() ?? imageNames.first ?? ""
    }
    
}
