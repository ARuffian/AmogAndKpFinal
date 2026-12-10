import Foundation
import SwiftUI
@Observable
class AppData {
    static let shared = AppData()
    
     var trans1 = Color(red: 48/255, green: 157/255, blue: 252/255) // 48, 157, 252
     var trans2 = Color(red: 70/255, green: 166/255, blue: 250/255) // 70, 166, 250
    var trans3 = Color(red: 93/255, green: 178/255, blue: 252/255) // 93, 178, 252
    var trans4 = Color(red: 110/255, green: 110/255, blue: 110/255)
    var trans5 = Color(red: 110/255, green: 110/255, blue: 110/255)
    var offYellow = Color(red: 199/255, green: 188/255, blue: 4/255)
    var colors = ["Red", "Blue", "Green", "Orange", "Pink", "Black", "Purple", "Yellow", "N/A"]
    
    
    private init() {} // Prevents creating duplicate instances
}
