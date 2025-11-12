//
//  AnimationBuddyView.swift
//  AnimationBuddy
//
//  Created by Mya Mahaley on 11/11/25.
//

import SwiftUI

struct AnimationBuddyView: View {
    var body: some View {
        TabView {
            Tab("Guide", systemImage: "book.pages") {
                AnimationsGuideView()
            }
            Tab("Implicit", systemImage: "sun.max") {
                ImplicitDemoView()
            }
            Tab("Explicit", systemImage: "moon") {
                ExplicitDemoView()
            }
            Tab("Marco", systemImage: "cloud") {
                AnimatableView()
            }
            Tab("Transitions", systemImage: "sparkles") {
                TransitionsDemoView()
            }
        }
    }
}

#Preview {
    AnimationBuddyView()
}
