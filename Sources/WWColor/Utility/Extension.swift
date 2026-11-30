//
//  Extension.swift
//  WWColor
//
//  Created by William.Weng on 2026/11/30.
//

import UIKit

// MARK: - WWColor (Initializers)
extension WWColor {

    /// 將 3 或 6 位 hex 轉為 RGB
    ///
    /// 支援：`FFF`、`FFFFFF`
    convenience init(rgbHex: String) {
        
        let hex = Self.expandedHex(rgbHex)
        guard hex.count == 6, let value = UInt32(hex, radix: 16) else { self.init(); return }

        self.init(red: Self.component(value, at: 16), green: Self.component(value, at: 8), blue: Self.component(value, at: 0), alpha: 1.0)
    }

    /// 將 4 或 8 位 hex 轉為 RGBA
    ///
    /// 支援：`FFFF`、`FFFFFFFF`
    convenience init(rgbaHex: String) {
        
        let hex = Self.expandedHex(rgbaHex)
        guard hex.count == 8, let value = UInt32(hex, radix: 16) else { self.init(); return }

        self.init(red: Self.component(value, at: 24), green: Self.component(value, at: 16), blue: Self.component(value, at: 8), alpha: Self.component(value, at: 0))
    }
}

// MARK: - WWColor (Static Functions)
extension WWColor {
    
    /// 隨機顏色
    /// - Returns: WWColor
    static func randomColor() -> WWColor { return .init(red: CGFloat.random(in: 0...1), green: CGFloat.random(in: 0...1), blue: CGFloat.random(in: 0...1), alpha: 1.0)}

    /// 將 0~255 的整數轉換為 WWColor 需要的 0.0~1.0 數值
    static func normalizedColorComponent(_ value: Int) -> CGFloat {
        let clampedValue = min(max(value, 0), 255)
        return CGFloat(clampedValue) / 255.0
    }
    
    /// 從 32-bit hex 數值中取出指定位置的 8-bit 顏色成分
    static func colorComponent(from value: UInt32, shiftedBy bits: UInt32 ) -> Int {
        Int((value >> bits) & 0xFF)
    }
    
    /// 將 `#FFF`、`#FFFFFF`、`#FFFFFFFF` 等格式正規化為純 hex 字串
    /// 移除 `#`、空白與換行，並檢查是否為合法 Hex 字串
    ///
    /// - Parameter hexString: 原始 Hex 字串
    /// - Throws: `WWColorError.invalidHexCharacters(hexString:)`
    /// - Returns: 純 Hex 字串，例如 `FF0000`
    static func normalizedHex(from hexString: String) throws -> String {
        
        let hex = hexString
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .drop(while: { $0 == "#" })
            .map(String.init)
            .joined()
        
        let isValid = !hex.isEmpty && hex.allSatisfy { $0.isHexDigit }
        
        guard isValid else { throw WWColorError.invalidHexCharacters(hexString: hexString) }
        return hex
    }
    
    /// 將 shorthand hex 展開為完整 hex
    ///
    /// `FFF` -> `FFFFFF`、`FFFF` -> `FFFFFFFF`
    static func expandedHex(_ hex: String) -> String {
        guard hex.count == 3 || hex.count == 4 else { return hex }
        return hex.map { "\($0)\($0)" }.joined()
    }

    /// 取出 32-bit hex 中指定位置的 8-bit 顏色成分
    static func component(_ value: UInt32, at bits: UInt32) -> CGFloat {
        CGFloat((value >> bits) & 0xFF) / 255.0
    }
    /// 將 0.0 ~ 1.0 的顏色成分轉為兩位 Hex 數字
    static func hexComponent(_ value: CGFloat) -> UInt {
        UInt((value * 255).rounded())
    }
    
    /// Data => RGBAInformation
    /// - Parameter bytes: Data
    /// - Returns: Constant.RGBAInformation?
    static func colorInfo(with bytes: UnsafePointer<UInt8>) -> RGBAInformation? {
        
        let red = CGFloat(bytes[0]) / 255
        let green = CGFloat(bytes[1]) / 255
        let blue = CGFloat(bytes[2]) / 255
        let alpha = CGFloat(bytes[3]) / 255
        
        return .init(red: red, green: green, blue: blue, alpha: alpha)
    }
}

// MARK: - WWColor (Functions)
extension WWColor {
    
    /// 將顏色轉為 Hex 字串
    ///
    /// - 不透明顏色：`#RRGGBB`
    /// - 含透明度顏色：`#RRGGBBAA`
    func hexString() -> String? {
        
        guard let rgba = RGBA() else { return nil }
        
        let red = Self.hexComponent(rgba.red)
        let green = Self.hexComponent(rgba.green)
        let blue = Self.hexComponent(rgba.blue)
        
        guard rgba.alpha < 1.0 else { return String(format: "#%02lX%02lX%02lX", red, green, blue) }
        
        let alpha = Self.hexComponent(rgba.alpha)
        return String(format: "#%02lX%02lX%02lX%02lX", red, green, blue, alpha)
    }
    
    /// 取得反相色
    ///
    /// 白色會變黑色；完全透明會回傳黑色
    func invertedColor() -> UIColor? {

        guard let rgba = RGBA() else { return nil }
        guard rgba.alpha > 0 else { return .init(red: 0, green: 0, blue: 0, alpha: 0) }

        return .init(red: 1.0 - rgba.red, green: 1.0 - rgba.green, blue: 1.0 - rgba.blue, alpha: 1.0 - rgba.alpha)
    }
    
    /// 取得相對亮度，範圍為 0.0 ~ 1.0
    func luminosityValue() -> CGFloat {
        
        guard let rgba = RGBA() else { return 0 }
        return 0.2126 * rgba.red + 0.7152 * rgba.green + 0.0722 * rgba.blue
    }
    
    /// 是否為深色（亮度小於 0.5）
    func isDarkColor() -> Bool { luminosityValue() < 0.5 }
    
    /// 取得顏色的 RGBA 值，每個成分範圍為 0.0 ~ 1.0
    func RGBA() -> RGBAInformation? {
        
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0
        
        guard getRed(&red, green: &green, blue: &blue, alpha: &alpha) else { return nil }
        return .init(red: red, green: green, blue: blue, alpha: alpha)
    }
    
    /// 取得 HSB 色彩值
    ///
    /// `hue` 範圍為 0 ~ 360，其餘為 0.0 ~ 1.0
    func HSB() -> HSBInformation {
        
        var hue: CGFloat = 0
        var saturation: CGFloat = 0
        var brightness: CGFloat = 0
        var alpha: CGFloat = 0
        
        getHue(&hue, saturation: &saturation, brightness: &brightness, alpha: &alpha)
        return .init(hue: hue * 360, saturation: saturation, brightness: brightness, alpha: alpha)
    }
    
    /// 取得 HSL 色彩值
    ///
    /// `hue` 範圍為 0 ~ 360，其餘為 0.0 ~ 1.0
    func HSL() -> HSLInformation {
        
        let hsb = HSB()
        
        let lightness = hsb.brightness * (1.0 - hsb.saturation / 2.0)
        let saturation = (lightness == 0 || lightness == 1) ? 0 : (hsb.brightness - lightness) / min(lightness, 1 - lightness)
        
        return .init(hue: hsb.hue, saturation: saturation, lightness: lightness, alpha: hsb.alpha)
    }
}

extension WWColor {
    
    /// 比較兩個顏色的 RGBA 值是否相同
    func equalRGB(_ color: WWColor) -> Bool {
        
        guard let lhs = RGBA(), let rhs = color.RGBA() else { return false }
        return lhs.red == rhs.red && lhs.green == rhs.green && lhs.blue == rhs.blue && lhs.alpha == rhs.alpha
    }

    /// 比較兩個顏色的 HSB 值是否相同
    func equalHSB(_ color: WWColor) -> Bool {
        
        let lhs = HSB()
        let rhs = color.HSB()

        return lhs.hue == rhs.hue && lhs.saturation == rhs.saturation && lhs.brightness == rhs.brightness && lhs.alpha == rhs.alpha
    }

    /// 比較兩個顏色的 HSL 值是否相同
    func equalHSL(_ color: WWColor) -> Bool {
        
        let lhs = HSL()
        let rhs = color.HSL()

        return lhs.hue == rhs.hue && lhs.saturation == rhs.saturation && lhs.lightness == rhs.lightness && lhs.alpha == rhs.alpha
    }
}
