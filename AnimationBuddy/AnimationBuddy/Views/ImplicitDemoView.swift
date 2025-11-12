//
//  ImplicitDemoView.swift
//  AnimationBuddy
//
//  Created by Mya Mahaley on 11/11/25.
//

import SwiftUI

struct ImplicitDemoView: View {
    @State private var animationAmount = 1.0
    
    var body: some View {
        ZStack {
            Color.appBlack.edgesIgnoringSafeArea(.all)
            ScrollView {
                VStack {
                    Text("Implicit Animations + Modifiers")
                        .font(.appBlack(size: 20))
                        .foregroundStyle(Color.appGreen)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .multilineTextAlignment(.center)
                    
                    ZStack {
                        Circle()
                            .foregroundStyle(Color.appLightGreen)
                            .overlay {
                                Text("Tap to animate!")
                                    .multilineTextAlignment(.center)
                                    .font(.appBold(size: 24))
                                    .foregroundStyle(Color.appBlack)
                                    .frame(maxWidth: .infinity, alignment: .center)
                            }
                            .onTapGesture {
                                animationAmount += 0.3
                            }
                            .frame(width: 200, height: 200)
                            .scaleEffect(animationAmount)
                            .animation(
                                .easeInOut(duration: 2)
                                .delay(0)
                                //.repeatCount(2)
                                .repeatCount(3)
                                //.repeatCount(3, autoreverses: false)
                                //.repeatForever()
                                ,
                                value: animationAmount
                            )
                    }
                    .padding(30)
                }
                .padding()
            }
        }
    }
}

#Preview {
    ImplicitDemoView()
}
