//
//  FinePrintView.swift
//  AmogAndKpFinal
//
//  Created by AARON MOGILINSKI on 12/16/26.
//

import SwiftUI

struct FinePrintView: View {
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
                Text("By accepting this contract you agree to a lot of things, such as the following: Aaron and Krystian may use your likeness in any advertising, can use you to promote any product they dem fit. They may also call upon your soul at any time to power Brennan's terrible electric kia soul, causing it to go four extra miles. On top of these it is also included that you may be summoned at any time to assist in any tasks they may need. By accepting this money you lso agree to be sentenced to eternal damnation, to whatever degree of that you find waiting for you after your time on the spinning rock. You also agree to become a door to door salesman for several pyramid schemes and selling vaccuums, that one is required so good luck. After all of that you do technically have a chance to earn your soul back by entering and winning season three of the Mr Beast games without paying off Mr Beast to let you win. Alternative option is to christmas carol the CEO's of anthropic, google, apple, EA, and at least 3 other fortune 500 companies, and all must be thoroughly and fundamentally changed by the experience. Should either of those conditions be met the ownership of your soul will return to you and you will be able to pass on to your correct intended afterlife. This offer may be redeemed multiple times and you will also have to clear multiple conditions to recover each time. By accepting this money you agree that this is a divine bond that must be treated as such and by absolutely no means can be broken.")
                    .fontDesign(.serif)
                
                
                
                
            }
        }
    }
}

#Preview {
    FinePrintView()
}
