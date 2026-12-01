[English](./README.en.md) | [正體中文](./README.md)

# [WWColor](https://swiftpackageindex.com/William-Weng)

[![Swift-5.10](https://img.shields.io/badge/Swift-5.10-orange.svg)](https://developer.apple.com/swift/)
[![iOS-17.0](https://img.shields.io/badge/iOS-17.0-pink.svg?style=flat)](https://developer.apple.com/swift/)
![TAG](https://img.shields.io/github/v/tag/William-Weng/WWColor)
![SPM](https://img.shields.io/badge/SPM-supported-brightgreen.svg)
[![LICENSE](https://img.shields.io/badge/LICENSE-MIT-yellow.svg?style=flat)](https://developer.apple.com/swift/)

**WWColor** 是一個輕量級的 `UIColor` 子類別，封裝 iOS 專案中常見的顏色建立、轉換與比較功能。

它的目的是避免將顏色相關的擴充功能直接加在全域的 `UIColor` 上，讓顏色處理集中在 `WWColor` 型別中，使用起來更明確、也更容易維護。

<img height="720" alt="Example" src="https://github.com/user-attachments/assets/17d261f2-3b26-4aa7-978e-c1877dd80c17" />

---

## 功能特色

- 以 RGB、RGBA 整數建立顏色
- 以 RGB、RGBA bitmap 陣列建立顏色
- 以 Hex 字串建立顏色，支援：
  - `#RGB`
  - `#RGBA`
  - `#RRGGBB`
  - `#RRGGBBAA`
- 取得顏色的 Hex、RGBA、HSB、HSL 資訊
- 取得隨機顏色
- 取得反相顏色
- 計算顏色的相對亮度
- 判斷顏色是否為深色
- 在 RGB、HSB、HSL 色彩空間比較顏色

---

## 安裝方式

### Swift Package Manager

在 `Package.swift` 中加入：

```swift
dependencies: [
    .package(url: "https://github.com/William-Weng/WWColor", from: "1.0.0")
]
```

## 參數一覽

| 參數 | 說明 |
|---|---|
| hex | 取得顏色的 Hex 字串；若無法取得則回傳 nil |
| rgba | 取得顏色的 RGBA 資訊；若無法取得則回傳 nil |
| hsb | 取得顏色的 HSB 資訊；若無法取得則回傳 nil |
| hsl | 取得顏色的 HSL 資訊；若無法取得則回傳 nil |
| inverted | 取得反相顏色；若無法取得則回傳 nil |
| luminosity | 取得顏色的相對亮度 |
| isDark | 判斷顏色是否為深色 |

## API 一覽

| API | 說明 |
|---|---|
| `WWColor.random` | 取得隨機顏色，不包含透明 |
| `init(red:green:blue:)` | 以 RGB 建立顏色 |
| `init(red:green:blue:alpha:)` | 以 RGBA 建立顏色 |
| `init(rgb:)` | 以 `0xRRGGBB` 建立顏色 |
| `init(rgba:)` | 以 `0xRRGGBBAA` 建立顏色 |
| `init(bitmap:)` | 以 RGB 或 RGBA bitmap 建立顏色 |
| `init(hexString:)` | 以 Hex 字串建立顏色 |
| `init(rgb:)` | 以 RGB Hex 字串建立顏色 |
| `init(rgba:)` | 以 RGBA Hex 字串建立顏色 |
| `init(color:)` | 以 UIColor 建立顏色，並保留透明度 |
| `hex` | 取得 Hex 字串 |
| `rgba` | 取得 RGBA 資訊 |
| `hsb` | 取得 HSB 資訊 |
| `hsl` | 取得 HSL 資訊 |
| `inverted` | 取得反相顏色 |
| `luminosity` | 取得相對亮度 |
| `isDark` | 判斷是否為深色 |
| `equal(_:colorSpace:)` | 在指定色彩空間比較顏色 |

## 錯誤一覽

可能發生的錯誤：

| 錯誤 | 說明 |
|---|---|
| `unsupportedHexFormat(hexString:supportedCounts:)` | Hex 字串長度不支援 |
| `invalidHexCharacters(hexString:)` | Hex 字串包含無效字元 |
| `unsupportedBitmapLength(count:)` | Bitmap 必須包含 3 或 4 個元素 |

## 使用範例

```swift
import UIKit
import WWColor

final class ViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        demo()
    }
}

private extension ViewController {
    
    func demo() {
        
        do {
            let color = try WWColor(hexString: "#FF8800CC")
            view.backgroundColor = color

            print("Hex：\(color.hex ?? "-")")
            print("RGBA：\(color.rgba ?? .init(red: 0, green: 0, blue: 0, alpha: 0))")
            print("HSB：\(color.hsb ?? .init(hue: 0, saturation: 0, brightness: 0, alpha: 0))")
            print("HSL：\(color.hsl ?? .init(hue: 0, saturation: 0, lightness: 0, alpha: 0))")
            
            print("Luminosity：\(color.luminosity)")
            print("Is Dark：\(color.isDark)")
            print("Inverted：\(color.inverted ?? .black)")
            
        } catch {
            print("Invalid color：\(error)")
        }
    }
}
```
