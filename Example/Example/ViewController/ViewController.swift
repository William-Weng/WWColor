//
//  ViewController.swift
//  Example
//
//  Created by William.Weng on 2026/11/30.
//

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
