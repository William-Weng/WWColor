//
//  Model.swift
//  WWColor
//
//  Created by William.Weng on 2026/11/30.
//

import Foundation

/// [RGBA 顏色資訊](https://stackoverflow.com/questions/28644311/how-to-get-the-rgb-code-int-from-an-uicolor-in-swift)
///
///  所有數值皆為 `0.0 ~ 1.0` 的標準化比例，例如 `1.0` 代表該顏色成分的最大值（255）
public struct RGBAInformation: CustomStringConvertible {

    public var description: String {
        "{ red: \(red), green: \(green), blue: \(blue), alpha: \(alpha) }"
    }
    
    public let red: CGFloat             // 紅色成分，範圍 `0.0 ~ 1.0`
    public let green: CGFloat           // 綠色成分，範圍 `0.0 ~ 1.0`
    public let blue: CGFloat            // 藍色成分，範圍 `0.0 ~ 1.0`
    public let alpha: CGFloat           // 透明度，範圍 `0.0 ~ 1.0` => `0.0` 為完全透明，`1.0` 為完全不透明
    
    public init(red: CGFloat, green: CGFloat, blue: CGFloat, alpha: CGFloat) {
        self.red = red
        self.green = green
        self.blue = blue
        self.alpha = alpha
    }
}

/// [HSB 顏色資訊](https://baike.baidu.hk/item/HSB色彩模式/5158440)
///
/// HSB 又稱 HSV，適合以「色相、飽和度、明度」描述顏色
public struct HSBInformation: CustomStringConvertible {

    public var description: String {
        "{ hue: \(hue), saturation: \(saturation), brightness: \(brightness), alpha: \(alpha) }"
    }
    
    public let hue: CGFloat            // 色相，範圍 `0.0 ~ 360.0` => 代表顏色在色相環上的角度，例如 `0` 為紅色、`120` 為綠色、`240` 為藍色
    public let saturation: CGFloat     // 飽和度，範圍 `0.0 ~ 1.0` => 數值越大，顏色越飽和；`0.0` 通常為灰色
    public let brightness: CGFloat     // 明度，範圍 `0.0 ~ 1.0` => 數值越大，顏色越亮；`0.0` 為黑色，`1.0` 為最亮狀態
    public let alpha: CGFloat          // 透明度，範圍 `0.0 ~ 1.0`
    
    public init(hue: CGFloat, saturation: CGFloat, brightness: CGFloat, alpha: CGFloat) {
        self.hue = hue
        self.saturation = saturation
        self.brightness = brightness
        self.alpha = alpha
    }
}

/// [HSL 顏色資訊](https://zh.wikipedia.org/zh-tw/HSL和HSV色彩空间)
///
/// HSL 以「色相、飽和度、亮度」描述顏色，其 Saturation 定義與 HSB 不同，不可直接互換比較
public struct HSLInformation: CustomStringConvertible {

    public var description: String {
        "{ hue: \(hue), saturation: \(saturation), lightness: \(lightness), alpha: \(alpha) }"
    }
    
    public let hue: CGFloat            // 色相，範圍 `0.0 ~ 360.0` => 代表顏色在色相環上的角度，例如 `0` 為紅色、`120` 為綠色、`240` 為藍色。
    public let saturation: CGFloat     // 飽和度，範圍 `0.0 ~ 1.0` => 描述顏色由灰色到純色的變化；數值越大，顏色越鮮豔
    public let lightness: CGFloat      // 亮度，範圍 `0.0 ~ 1.0` => `0.0` 為黑色，`0.5` 為標準亮度，`1.0` 為白色
    public let alpha: CGFloat          // 透明度，範圍 `0.0 ~ 1.0`
    
    public init(hue: CGFloat, saturation: CGFloat, lightness: CGFloat, alpha: CGFloat) {
        self.hue = hue
        self.saturation = saturation
        self.lightness = lightness
        self.alpha = alpha
    }
}
