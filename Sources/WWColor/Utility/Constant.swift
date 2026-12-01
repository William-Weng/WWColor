//
//  Constant.swift
//  WWColor
//
//  Created by William.Weng on 2026/11/30.
//

import UIKit

/// [色彩空間](https://www.tellustek.com/color-model-01-hex-rgb-hsb-hsl/)
///
/// 用於決定顏色比較、轉換或顯示時所採用的色彩模式
public enum ColorSpace {

    case RGB    // RGB：紅、綠、藍三原色
    case HSB    // HSB（又稱 HSV）：色相、飽和度、明度
    case HSL    // HSL：色相、飽和度、亮度
}

/// `WWColor` 建立或解析顏色時可能發生的錯誤
public enum WWColorError: Error {

    /// 不支援的 bitmap 長度
    ///
    /// - Parameter count: 實際收到的 byte 數量
    case unsupportedBitmapLength(count: Int)
    
    /// 不支援的 Hex 格式
    ///
    /// - Parameters:
    ///   - hexString: 原始輸入字串
    ///   - supportedCounts: 支援的 Hex 位數
    case unsupportedHexFormat(hexString: String, supportedCounts: [Int])

    /// 不支援的色彩空間，無法取得 RGBA（例如 Pattern 顏色）
    ///
    /// - Parameter description: 來源顏色的描述文字
    case unsupportedColorSpace(description: String)
    
    /// Hex 字串包含無效字元
    ///
    /// - Parameter hexString: 原始輸入字串
    case invalidHexCharacters(hexString: String)
}
