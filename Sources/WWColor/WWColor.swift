//
//  WWColor.swift
//  WWColor
//
//  Created by William.Weng on 2026/11/30.
//

import UIKit

/// WWColor：專案專用的顏色型別
///
/// 將顏色相關的擴充功能封裝在 `WWColor`，避免直接污染全域的 `UIColor` API
public final class WWColor: UIColor, @unchecked Sendable {}

// MARK: - WWColor (Static Parameters)
extension WWColor {
    static var random: WWColor { Self.randomColor() }   // 取得隨機顏色 (不包含透明)
}

// MARK: - WWColor (Parameters)
public extension WWColor {
    
    var hex: String? { hexString() }                    // 取得顏色的 Hex 字串
    
    var rgba: RGBAInformation? { RGBA() }               // 取得顏色的 RGBA 資訊
    var hsb: HSBInformation? { HSB() }                  // 取得顏色的 HSB 資訊
    var hsl: HSLInformation? { HSL() }                  // 取得顏色的 HSL 資訊
    
    var inverted: UIColor? { invertedColor() }          // 取得反相顏色
    var luminosity: CGFloat { luminosityValue() }       // 取得顏色的相對亮度
    var isDark: Bool { isDarkColor() }                  // 判斷是否為深色
}

// MARK: - WWColor (Initializers)
public extension WWColor {
    
    /// WWColor(red: 255, green: 255, blue: 255, alpha: 255)
    ///
    /// - Parameters:
    ///   - red: 紅色，範圍 0~255
    ///   - green: 綠色，範圍 0~255
    ///   - blue: 藍色，範圍 0~255
    ///   - alpha: 透明度，範圍 0~255
    convenience init(red: Int, green: Int, blue: Int, alpha: Int) {
        self.init(red: Self.normalizedColorComponent(red), green: Self.normalizedColorComponent(green), blue: Self.normalizedColorComponent(blue), alpha: Self.normalizedColorComponent(alpha))
    }
    
    /// WWColor(red: 255, green: 255, blue: 255)
    ///
    /// - Parameters:
    ///   - red: 紅色，範圍 0~255
    ///   - green: 綠色，範圍 0~255
    ///   - blue: 藍色，範圍 0~255
    convenience init(red: Int, green: Int, blue: Int) {
        self.init(red: red, green: green, blue: blue, alpha: 255)
    }

    /// WWColor(rgb: 0xFFFFFF)
    ///
    /// - Parameter rgb: RGB 色碼的 16 進位數值，格式為 `0xRRGGBB`
    convenience init(rgb: UInt32) {
        self.init(red: Self.colorComponent(from: rgb, shiftedBy: 16), green: Self.colorComponent(from: rgb, shiftedBy: 8), blue: Self.colorComponent(from: rgb, shiftedBy: 0), alpha: 255)
    }

    /// WWColor(rgba: 0xFFFFFFFF)
    ///
    /// - Parameter rgba: RGBA 色碼的 16 進位數值，格式為 `0xRRGGBBAA`
    convenience init(rgba: UInt32) {
        self.init(red: Self.colorComponent(from: rgba, shiftedBy: 24), green: Self.colorComponent(from: rgba, shiftedBy: 16), blue: Self.colorComponent(from: rgba, shiftedBy: 8), alpha: Self.colorComponent(from: rgba, shiftedBy: 0))
    }

    /// 以 RGB 或 RGBA bitmap 建立 `WWColor`
    ///
    /// - Parameter bitmap: 顏色 bytes
    ///   - 3 個元素：`[R, G, B]`，Alpha 預設為 `255`
    ///   - 4 個元素：`[R, G, B, A]`
    /// - Throws: `WWColorError.unsupportedBitmapLength(count:)`
    /// - Returns: `WWColor`
    convenience init(bitmap: [UInt8]) throws {
        
        switch bitmap.count {
        case 3: self.init(red: Int(bitmap[0]), green: Int(bitmap[1]), blue: Int(bitmap[2]), alpha: 255)
        case 4: self.init(red: Int(bitmap[0]), green: Int(bitmap[1]), blue: Int(bitmap[2]), alpha: Int(bitmap[3]))
        default: throw WWColorError.unsupportedBitmapLength(count: bitmap.count)
        }
    }

    /// 以 Hex 字串建立 `WWColor`
    ///
    /// 支援格式：
    /// - `#RGB`
    /// - `#RGBA`
    /// - `#RRGGBB`
    /// - `#RRGGBBAA`
    ///
    /// - Parameter hexString: 顏色的 16 進位字串，`#` 可省略
    /// - Throws: `WWColorError.unsupportedHexFormat(hexString:supportedCounts:)` 或 `WWColorError.invalidHexCharacters(hexString:)`
    convenience init(hexString: String) throws {
        
        let hex = try Self.normalizedHex(from: hexString)

        switch hex.count {
        case 3: self.init(rgbHex: hex)
        case 4: self.init(rgbaHex: hex)
        case 6: self.init(rgbHex: hex)
        case 8: self.init(rgbaHex: hex)
        default: throw WWColorError.unsupportedHexFormat(hexString: hexString, supportedCounts: [3, 4, 6, 8])
        }
    }
    
    /// 以 RGB Hex 字串建立 `WWColor`
    ///
    /// 支援格式：
    /// - `#RGB`
    /// - `#RRGGBB`
    ///
    /// - Parameter rgb: RGB 顏色的 16 進位字串，`#` 可省略
    /// - Throws: `WWColorError.unsupportedHexFormat(hexString:supportedCounts:)` 或 `WWColorError.invalidHexCharacters(hexString:)`
    convenience init(rgb: String) throws {
        
        let hex = try Self.normalizedHex(from: rgb)

        switch hex.count {
        case 3, 6: self.init(rgbHex: hex)
        default: throw WWColorError.unsupportedHexFormat(hexString: rgb, supportedCounts: [3, 6])
        }
    }
    
    /// 以 RGBA Hex 字串建立 `WWColor`
    ///
    /// 支援格式：
    /// - `#RGBA`
    /// - `#RRGGBBAA`
    ///
    /// - Parameter rgba: RGBA 顏色的 16 進位字串，`#` 可省略
    /// - Throws: `WWColorError.unsupportedHexFormat(hexString:supportedCounts:)` 或 `WWColorError.invalidHexCharacters(hexString:)`
    convenience init(rgba: String) throws {
        
        let hex = try Self.normalizedHex(from: rgba)
        
        switch hex.count {
        case 4, 8: self.init(rgbaHex: hex)
        default: throw WWColorError.unsupportedHexFormat(hexString: rgba, supportedCounts: [4, 8])
        }
    }
    
    /// 以 `UIColor` 建立 `WWColor`，保留原本的透明度
    ///
    /// - Parameter color: 來源顏色
    /// - Throws: `WWColorError.unsupportedColorSpace(color:)`，例如 Pattern 顏色無法取得 RGBA
    convenience init(color: UIColor) throws {

        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0
        
        guard color.getRed(&red, green: &green, blue: &blue, alpha: &alpha) else { throw WWColorError.unsupportedColorSpace(description: color.description) }
        self.init(red: red, green: green, blue: blue, alpha: alpha)
    }
}

// MARK: - WWColor (Static Functions)
extension WWColor {
    
    /// Data => WWColor
    /// - Parameter bytes: Data
    /// - Returns: WWColor?
    static func convertColor(with bytes: UnsafePointer<UInt8>) -> WWColor? {
        guard let info = Self.colorInfo(with: bytes) else { return nil }
        return .init(red: info.red, green: info.green, blue: info.blue, alpha: info.alpha)
    }
}

// MARK: - WWColor (Operators)
public extension WWColor {

    /// 比較兩個顏色的 RGBA 值是否完全相同
    ///
    /// ```swift
    /// let color1 = WWColor(hexString: "#FF0000")
    /// let color2 = WWColor(hexString: "#FF0000")
    ///
    /// if color1 == color2 {
    ///     // 兩個顏色相同
    /// }
    /// ```
    static func == (lhs: WWColor, rhs: WWColor) -> Bool {
        lhs.equalRGB(rhs)
    }
}

// MARK: - WWColor (Functions)
public extension WWColor {
    
    /// 比較顏色是否相同
    ///
    /// - Parameters:
    ///   - color:要比較的顏色
    ///   - colorSpace: 比較時使用的色彩模式
    /// - Returns: 兩個顏色在指定色彩模式下是否完全相同
    func equal(_ color: WWColor, colorSpace: ColorSpace = .RGB) -> Bool {
        
        switch colorSpace {
        case .RGB: return equalRGB(color)
        case .HSB: return equalHSB(color)
        case .HSL: return equalHSL(color)
        }
    }
}
