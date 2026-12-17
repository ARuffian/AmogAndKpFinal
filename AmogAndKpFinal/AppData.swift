import Foundation
import SwiftUI
@Observable
class AppData {
    static let shared = AppData()
    
    var playerBalance = 500
    
     var trans1 = Color(red: 48/255, green: 157/255, blue: 252/255) // 48, 157, 252
     var trans2 = Color(red: 70/255, green: 166/255, blue: 250/255) // 70, 166, 250
    var trans3 = Color(red: 93/255, green: 178/255, blue: 252/255) // 93, 178, 252
    var trans4 = Color(red: 115/255, green: 187/255, blue: 250/255) // 115, 187, 250
    var trans5 = Color(red: 115/255, green: 223/255, blue: 250/255) // 115, 223, 250
    var trans6 = Color(red: 77/255, green: 241/255, blue: 250/255) // 77, 241, 250
    var end = Color(red: 64/255, green: 245/255, blue: 255/255) // 64, 245, 255
    
    var tran1 = Color(red: 245/255, green: 5/255, blue: 29/255) // 245, 5, 29
    var tran2 = Color(red: 245/255, green: 33/255, blue: 5/255) // 245, 33, 5
   var tran3 = Color(red: 245/255, green: 53/255, blue: 5/255) // 245, 53, 5
   var tran4 = Color(red: 245/255, green: 61/255, blue: 5/255) // 245, 61, 5
   var tran5 = Color(red: 245/255, green: 73/255, blue: 5/255) // 245, 73, 5
   var tran6 = Color(red: 245/255, green: 93/255, blue: 5/255) // 245, 93, 5
   var ends = Color(red: 245/255, green: 125/255, blue: 5/255) // 245, 125, 5
    
    
    private init() {} // Prevents creating duplicate instances
}
