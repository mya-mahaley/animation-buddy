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
        case spring = "Spring"
        case bouncy = "Bouncy"
        case smooth = "Smooth"
        case snappy = "Snappy"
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
            case .interactiveSpring:
                /// Response: The stiffness of the spring, defined as an approximate duration in seconds. A value of zero requests an infinitely-stiff spring, suitable for driving interactive animations. (Lower == faster)

                /// Damping: the amount of "drag" or friction applied to the motion, determining how bouncy the spring is  0 indicates no damping (the object will bounce forever), while a value close to 1.0 (critical damping) ensures the animation settles at its destination with minimal or no overshoot.
                
                /// Blend Duration: This parameter controls how smoothly the interactiveSpring animation transitions (blends) into or out of other concurrent spring animations acting on the same property
                Animation.interactiveSpring(response: 0.15, dampingFraction: 0.86, blendDuration: 0.25)
            case .interpolatingSpring:
                /// Mass: simulated weight of the object (more mass = slower movement and acceleration)
                
                /// Stiffness: objects resistance to being stetched (stiffer = snappier)
                
                /// Damping: force that slows down the motion and  brings object to rest (lower == long time to slow down == bouncier
                
                /// Initial Velocity: starting speed of an animation
                Animation.interpolatingSpring(mass: 1, stiffness: 1, damping: 0.5, initialVelocity: 10)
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
                VStack(spacing: 32) {
                    VStack {
                        Text(selectedAnimation.rawValue)
                            .multilineTextAlignment(.center)
                            .font(.appBlack(size: 30))
                            .foregroundStyle(Color.appLightGreen)
                            .frame(maxWidth: .infinity, alignment: .center)
                    }
                    ZStack {
                        Circle()
                            .foregroundStyle(Color.white)
                            .frame(width: 300, height: 300)
                        Circle()
                            .foregroundStyle(Color.appGreen.opacity(0.5))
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
                            .animation(selectedAnimation.animation.speed(0.4), value: scaleEffect)
                    }
                    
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
            scaleEffect = 1.5
        } else {
            scaleEffect = 1
        }
    }
}

#Preview {
    AnimationsGuideView()
}
