//
//  AnimationsGuideView.swift
//  AnimationBuddy
//
//  Created by Mya Mahaley on 11/11/25.
//

import SwiftUI

struct AnimationsGuideView: View {
    enum AnimationBuddy: String, CaseIterable, Identifiable {
        case defaultAnimation = "Default"
        case linear = "Linear"
        case easeIn = "Ease In"
        case easeOut = "Ease Out"
        case easeInOut = "Ease In Out"
        case bouncy = "Bouncy"
        case smooth = "Smooth"
        case snappy = "Snappy"
        case spring = "Spring"
        case interactiveSpring = "Interactive Spring"
        case interpolatingSpring = "Interpolation Spring"
        
        var id: String {
            self.rawValue
        }
        
        var animation: Animation {
            switch self {
            case .defaultAnimation: Animation.default
            case .linear: Animation.linear
            case .easeIn: Animation.easeIn
            case .easeOut: Animation.easeOut
            case .easeInOut: Animation.easeInOut
            case .bouncy: Animation.bouncy
            case .smooth: Animation.smooth
            case .snappy: Animation.snappy
            case .spring: Animation.spring
            case .interactiveSpring: Animation.interactiveSpring
            case .interpolatingSpring: Animation.interpolatingSpring
            }
        }
    }
    
    @State var selectedAnimation = AnimationBuddy.defaultAnimation
    @State var scaleEffect = 1.0
    let columns = [GridItem(.flexible()), GridItem(.flexible())]
    
    var body: some View {
        ZStack {
            Color.appBlack
                .edgesIgnoringSafeArea(.all)
            ScrollView {
                VStack(spacing: 64) {
                    VStack {
                        Text("Animations Guide")
                            .font(.appBold(size: 20))
                            .foregroundStyle(Color.appGreen)
                        Text(selectedAnimation.rawValue)
                            .multilineTextAlignment(.center)
                            .font(.appBlack(size: 30))
                            .foregroundStyle(Color.appLightGreen)
                            .frame(maxWidth: .infinity, alignment: .center)
                    }
                    Circle()
                        .foregroundStyle(Color.appGreen)
                        .overlay {
                            Text("Tap to animate!")
                                .multilineTextAlignment(.center)
                                .font(.appBold(size: 24))
                                .foregroundStyle(Color.appBlack)
                                .frame(maxWidth: .infinity, alignment: .center)
                        }
                        .onTapGesture {
                            toggleScaleEffect()
                        }
                        .frame(width: 200, height: 200)
                        .scaleEffect(scaleEffect)
                        .animation(selectedAnimation.animation.speed(1.2), value: scaleEffect)
                    
                    LazyVGrid(columns: columns) {
                        ForEach(AnimationBuddy.allCases) { animationBuddy in
                            Button {
                                selectedAnimation = animationBuddy
                                toggleScaleEffect()
                            } label: {
                                Text(animationBuddy.rawValue)
                                    .font(.appBold(size: 18))
                                    .padding(12)
                                    .frame(maxWidth: .infinity)
                                    .background(Color.appDarkGreen.opacity(0.2).clipShape(RoundedRectangle(cornerRadius: 8)))
                            }
                            
                            
                        }
                    }
                }
                .padding()
            }
        }
        .edgesIgnoringSafeArea(.horizontal)
        
    }
    
    private func toggleScaleEffect() {
        if scaleEffect == 1 {
            scaleEffect = 1.6
        } else {
            scaleEffect = 1
        }
    }
}

#Preview {
    AnimationsGuideView()
}
