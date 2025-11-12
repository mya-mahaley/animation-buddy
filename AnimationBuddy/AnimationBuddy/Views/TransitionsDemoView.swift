//
//  TransitionsDemoView.swift
//  AnimationBuddy
//
//  Created by Mya Mahaley on 11/11/25.
//

import SwiftUI

struct TransitionsDemoView: View {
    @State var showingDarkCircle: Bool = false
    @State var showingDarkCircle2: Bool = false
    
    var body: some View {
        ZStack {
            Color.appBlack.edgesIgnoringSafeArea(.all)
            ScrollView {
                VStack(spacing: 32) {
                    Text("Transitions")
                        .font(.appBlack(size: 20))
                        .foregroundStyle(Color.appGreen)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity, alignment: .center)
                    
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
                            .frame(width: 200, height: 200)
                        
                        if showingDarkCircle {
                            Circle()
                                .foregroundStyle(Color.appDarkGreen)
                                .frame(width: 200, height: 200)
                                .transition(.slide)
                        }
                           
                    }
                    .onTapGesture {
                        withAnimation {
                            showingDarkCircle.toggle()
                        }
                    }
                    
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
                            .frame(width: 200, height: 200)
                        
                        if showingDarkCircle2 {
                            Circle()
                                .foregroundStyle(Color.appDarkGreen)
                                .frame(width: 200, height: 200)
                                .transition(.customPivot)
                        }
                           
                    }
                    .onTapGesture {
                        withAnimation {
                            showingDarkCircle2.toggle()
                        }
                    }
                }
                .padding()
            }
        }
    }
}


struct CustomRotation: ViewModifier {
    let amount: Double
    let anchor: UnitPoint
    
    func body(content: Content) -> some View {
        content
            .rotationEffect(.degrees(amount), anchor: anchor)
    }
}
extension AnyTransition {
    static var customPivot: AnyTransition {
        /// Returns a transition defined between an active modifier and an identity
        /// modifier.
        ///
        .modifier(active: CustomRotation(amount: -180, anchor: .top), identity: CustomRotation(amount: 0, anchor: .bottom))
    }
}

#Preview {
    TransitionsDemoView()
}
