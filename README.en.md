[English](./README.en.md) | [正體中文](./README.md)

# [WWColor](https://swiftpackageindex.com/William-Weng)

[![Swift-5.10](https://img.shields.io/badge/Swift-5.10-orange.svg)](https://developer.apple.com/swift/)
[![iOS-17.0](https://img.shields.io/badge/iOS-17.0-pink.svg?style=flat)](https://developer.apple.com/swift/)
![TAG](https://img.shields.io/github/v/tag/William-Weng/WWColor)
![SPM](https://img.shields.io/badge/SPM-supported-brightgreen.svg)
[![LICENSE](https://img.shields.io/badge/LICENSE-MIT-yellow.svg?style=flat)](https://developer.apple.com/swift/)

**WWColor** is a lightweight `UIColor` subclass that encapsulates common color creation, conversion, and comparison features for iOS projects.

It keeps color-related extensions within the `WWColor` type instead of polluting the global `UIColor` API, making color handling more explicit and easier to maintain.

<img height="720" alt="Example" src="https://github.com/user-attachments/assets/17d261f2-3b26-4aa7-978e-c1877dd80c17" />

---

## Features

- Create colors from RGB or RGBA integer values
- Create colors from RGB or RGBA bitmap arrays
- Create colors from Hex strings, supporting:
  - `#RGB`
  - `#RGBA`
  - `#RRGGBB`
  - `#RRGGBBAA`
- Get the Hex, RGBA, HSB, and HSL information of a color
- Get a random color
- Get an inverted color
- Calculate the relative luminosity of a color
- Determine whether a color is dark
- Compare colors in the RGB, HSB, or HSL color space

---

## Installation

### Swift Package Manager

Add the following to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/William-Weng/WWColor", from: "1.0.0")
]
```

## Parameters

| Parameter | Description |
|---|---|
| `hex` | Gets the Hex string of the color; returns `nil` if unavailable |
| `rgba` | Gets the RGBA information of the color; returns `nil` if unavailable |
| `hsb` | Gets the HSB information of the color; returns `nil` if unavailable |
| `hsl` | Gets the HSL information of the color; returns `nil` if unavailable |
| `inverted` | Gets the inverted color; returns `nil` if unavailable |
| `luminosity` | Gets the relative luminosity of the color |
| `isDark` | Determines whether the color is dark |

## API Overview

| API | Description |
|---|---|
| `WWColor.random` | Gets a random color without transparency |
| `init(red:green:blue:)` | Creates a color from RGB values |
| `init(red:green:blue:alpha:)` | Creates a color from RGBA values |
| `init(rgb:)` | Creates a color from `0xRRGGBB` |
| `init(rgba:)` | Creates a color from `0xRRGGBBAA` |
| `init(bitmap:)` | Creates a color from an RGB or RGBA bitmap |
| `init(hexString:)` | Creates a color from a Hex string |
| `init(rgb:)` | Creates a color from an RGB Hex string |
| `init(rgba:)` | Creates a color from an RGBA Hex string |
| `init(color:)` | Creates a color from a UIColor, preserving its alpha |
| `hex` | Gets the Hex string |
| `rgba` | Gets the RGBA information |
| `hsb` | Gets the HSB information |
| `hsl` | Gets the HSL information |
| `inverted` | Gets the inverted color |
| `luminosity` | Gets the relative luminosity |
| `isDark` | Determines whether the color is dark |
| `equal(_:colorSpace:)` | Compares colors in the specified color space |

## Errors

Possible errors:

| Error | Description |
|---|---|
| `unsupportedHexFormat(hexString:supportedCounts:)` | The Hex string length is unsupported |
| `invalidHexCharacters(hexString:)` | The Hex string contains invalid characters |
| `unsupportedBitmapLength(count:)` | The bitmap must contain 3 or 4 elements |

## Usage Example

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

            print("Hex: \(color.hex ?? "-")")
            print("RGBA: \(color.rgba ?? .init(red: 0, green: 0, blue: 0, alpha: 0))")
            print("HSB: \(color.hsb ?? .init(hue: 0, saturation: 0, brightness: 0, alpha: 0))")
            print("HSL: \(color.hsl ?? .init(hue: 0, saturation: 0, lightness: 0, alpha: 0))")
            
            print("Luminosity: \(color.luminosity)")
            print("Is Dark: \(color.isDark)")
            print("Inverted: \(color.inverted ?? .black)")
            
        } catch {
            print("Invalid color: \(error)")
        }
    }
}
```
