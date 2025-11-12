//
//  AnimatableView.swift
//  AnimationBuddy
//
//  Created by Mya Mahaley on 11/12/25.
//
import SwiftUI

struct NumberView: View {
    var number: Float
    
    var body: some View {
        HStack {
            Text("Basic Animation: ")
                .font(.appBlack(size: 18))
                .foregroundStyle(Color.appLightGreen)
            Spacer()
            Text(number.formatted())
                .font(.appBlack(size: 32))
                .foregroundStyle(Color.appLightGreen)
                .multilineTextAlignment(.trailing)
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
    }
}

@Animatable
// By default the animatable macro tries to animate all values
struct AnimatableNumberView: View {
    /// Animatable macro only works with numbers that conform to the VerctorArithmetic Protocol
    /// Default Animatable protol: uses scalar multiplication to query the vector magnitude of a value
    var number: Float
    
    var body: some View {
        HStack {
            Text("With @Animatable: ")
                .font(.appBlack(size: 18))
                .foregroundStyle(Color.appLightGreen)
            Spacer()
            Text(number.formatted())
                .font(.appBlack(size: 32))
                .foregroundStyle(Color.appLightGreen)
                .multilineTextAlignment(.trailing)
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
    }
}

struct AnimatableView: View {
    @State var numberFloat: Float = 0
    
    var body: some View {
        ZStack {
            Color.appBlack
                .edgesIgnoringSafeArea(.all)
            ScrollView {
                VStack {
                    Text("@Animatable Macro")
                        .font(.appBlack(size: 36))
                        .foregroundStyle(Color.appGreen)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.bottom, 32)
                    
                    NumberView(number: numberFloat)
                        .animation(.default, value: numberFloat)
                    AnimatableNumberView(number: numberFloat)
                        .animation(.default, value: numberFloat)
                    
                    Button {
                        numberFloat = 100
                    } label: {
                        Text("Animate")
                            .font(.appBold(size: 18))
                            .padding(12)
                            .frame(maxWidth: .infinity)
                            .background(Color.appDarkGreen.opacity(0.2).clipShape(RoundedRectangle(cornerRadius: 8)))
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    AnimatableView()
}
