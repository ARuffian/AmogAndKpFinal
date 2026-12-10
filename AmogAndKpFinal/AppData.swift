import Foundation
import SwiftUI
@Observable
class AppData {
    static let shared = AppData()
    
     var trans1 = Color(red: 191/255, green: 182/255, blue: 6/255)
    // var goodPurple = Color(red: 110/255, green: 110/255, blue: 110/255) 191, 182, 6
     var trans2 = Color(red: 110/255, green: 104/255, blue: 3/255)
    // var cyrano = Color(red: 240/255, green: 156/255, blue: 15/255) 110, 104, 3 199, 188, 4
    var offYellow = Color(red: 199/255, green: 188/255, blue: 4/255)
    var colors = ["Red", "Blue", "Green", "Orange", "Pink", "Black", "Purple", "Yellow", "N/A"]
    
    
    private init() {} // Prevents creating duplicate instances
}
