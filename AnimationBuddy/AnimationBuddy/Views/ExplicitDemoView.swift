//
//  ExplicitDemoView.swift
//  AnimationBuddy
//
//  Created by Mya Mahaley on 11/11/25.
//

import SwiftUI

struct ExplicitDemoView: View {
    @State private var rotationAngle: Angle = Angle(degrees: 0)
    @State private var scaleEffect: CGFloat = 1
    
    var body: some View {
        ZStack {
            Color.appBlack.edgesIgnoringSafeArea(.all)
            ScrollView {
                VStack(spacing: 32) {
                    VStack {
                        Text("Explicit Animations")
                            .font(.appBlack(size: 20))
                            .foregroundStyle(Color.appGreen)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity, alignment: .center)
                        
                        Text("Rotation angle: \(rotationAngle.degrees)")
                            .font(.appBlack(size: 32))
                            .foregroundStyle(Color.appLightGreen)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity, alignment: .center)
                    }
                    
                    Circle()
                        .frame(width: 200, height: 200)
                        .foregroundStyle(Color.appLightGreen)
                        .rotation3DEffect(rotationAngle, axis: (1, 0, 0))
                        .scaleEffect(scaleEffect)
                    
                    VStack {
                        Button {
                            toggleRotation()
                        } label: {
                            Text("Rotate")
                                .font(.appBold(size: 18))
                                .padding(12)
                                .frame(maxWidth: .infinity)
                                .background(Color.appDarkGreen.opacity(0.2).clipShape(RoundedRectangle(cornerRadius: 8)))
                        }
                        
                        Button {
                            toggleRotationWithAnimation()
                        } label: {
                            Text("Rotate with Animation")
                                .font(.appBold(size: 18))
                                .padding(12)
                                .frame(maxWidth: .infinity)
                                .background(Color.appDarkGreen.opacity(0.2).clipShape(RoundedRectangle(cornerRadius: 8)))
                        }
                    }
                    
                    VStack {
                        Stepper(value: $scaleEffect, in: 1...10) {
                            Text("Scale: \(scaleEffect)")
                                .font(.appBlack(size: 20))
                                .foregroundStyle(Color.appDarkGreen)
                                .padding(12)
                        }
                        .frame(maxWidth: .infinity)
                        .background(Color.appLightGreen.opacity(0.9).clipShape(RoundedRectangle(cornerRadius: 8)))
                        
                        Stepper(value: $scaleEffect.animation(), in: 1...10) {
                            Text("Scale (with Animation): \(scaleEffect)")
                                .font(.appBlack(size: 18))
                                .foregroundStyle(Color.appDarkGreen)
                                .padding(12)
                        }
                        .frame(maxWidth: .infinity)
                        .background(Color.appLightGreen.opacity(0.9).clipShape(RoundedRectangle(cornerRadius: 8)))
                    }
                }
                .padding()
            }
        }
    }
    
    private func toggleRotation() {
        if rotationAngle.degrees == 360 {
            rotationAngle = Angle(degrees: 0)
        } else {
            rotationAngle = Angle(degrees: 360)
        }
    }
    
    private func toggleRotationWithAnimation() {
        withAnimation {
            if rotationAngle.degrees == 360 {
                rotationAngle = Angle(degrees: 0)
            } else {
                rotationAngle = Angle(degrees: 360)
            }
        }
    }
    
    private func toggleRotationWithAnimation2() {
        if rotationAngle.degrees == 360 {
            withAnimation(.easeOut(duration: 5)) {
                rotationAngle = Angle(degrees: 0)
            }
        } else {
            withAnimation(.easeOut(duration: 1)) {
                rotationAngle = Angle(degrees: 360)
            }
        }
    }
}

#Preview {
    ExplicitDemoView()
}
