//
//  Font+Extension.swift
//  AnimationBuddy
//
//  Created by Mya Mahaley on 11/11/25.
//
import SwiftUI

public extension Font {
    static func appRegular(size: CGFloat) -> Font {
        Font.custom(FontNames.regular.rawValue, size: size)
    }
    
    static func appSemiBold(size: CGFloat) -> Font {
        Font.custom(FontNames.semiBold.rawValue, size: size)
    }
    
    static func appBold(size: CGFloat) -> Font {
        Font.custom(FontNames.bold.rawValue, size: size)
    }
    
    static func appBlack(size: CGFloat) -> Font {
        Font.custom(FontNames.black.rawValue, size: size)
    }
    
    
    static let appSmall = appRegular(size: 14)
    static let appMedium = appRegular(size: 18)
    static let appLarge = appRegular(size: 12)
    
    static let appSmallSemiBold = appSemiBold(size: 14)
    static let appMediumSemiBold = appSemiBold(size: 18)
    static let appLargeSemiBold = appSemiBold(size: 20)
    
    static let appSmallBold = appBold(size: 14)
    static let appMediumBold = appBold(size: 18)
    static let appLargeBold = appBold(size: 20)
    
    static let appSmallBlack = appBlack(size: 14)
    static let appMediumBlack = appBlack(size: 18)
    static let appLargeBlack = appBlack(size: 20)
}

enum FontNames: String, CaseIterable {
    case bold = "MavenPro-Bold"
    case semiBold = "MavenPro-SemiBold"
    case regular = "MavenPro-Regular"
    case black = "MavenPro-Black"
}
