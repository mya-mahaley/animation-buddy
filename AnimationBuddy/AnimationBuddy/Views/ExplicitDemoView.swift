//
//  ExplicitDemoView.swift
//  AnimationBuddy
//
//  Created by Mya Mahaley on 11/11/25.
//

import SwiftUI

struct ExplicitDemoView: View {
    var body: some View {
        ZStack {
            Color.appBlack.edgesIgnoringSafeArea(.all)
            VStack {
                Text("Explicit Animations")
                    .font(.appBlack(size: 40))
                    .foregroundStyle(Color.appLightGreen)
            }
            .padding()
        }
    }
}

#Preview {
    ExplicitDemoView()
}
