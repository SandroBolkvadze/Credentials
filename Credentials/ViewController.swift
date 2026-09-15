//
//  ViewController.swift
//  Credentials
//
//  Created by Sandro Bolkvadze on 2026-09-15.
//

import UIKit

class ScaledPixelUIView: UIView {
    var wRatio = 0.0
    var hRatio = 0.0
    
    convenience init(frame: CGRect, wRatio: Double, hRatio: Double) {
        self.init(frame: frame)
        self.wRatio = wRatio
        self.hRatio = hRatio
    }
    
    func addSubViewWithScaled(x: Double, y: Double, width: Double, height: Double) {
        addSubview(UIView(frame: CGRect(x: x * wRatio * frame.width, y: y * hRatio * frame.height, width: width * wRatio * frame.width, height: height * hRatio * frame.height)))
    }
}

class ViewController: UIViewController {
    let wSize = 175.0
    let hSize = 175.0
    
    let wRatio = 1.0 / 11.0
    let hRatio = 1.0 / 12.0
    
    var firstSymbolUV:  UIView!
    var secondSymbolUV: UIView!
    
    func createSymbolS() -> ScaledPixelUIView {
        let symbolUV = ScaledPixelUIView(frame: CGRect(x: view.frame.width / 2.0 - wSize, y: (view.frame.height - hSize) / 2, width: wSize, height: hSize), wRatio: wRatio, hRatio: hRatio)
    
        symbolUV.addSubViewWithScaled(x: 7, y: 3, width: 2, height: 1)
        symbolUV.addSubViewWithScaled(x: 3, y: 2, width: 5, height: 1)
        symbolUV.addSubViewWithScaled(x: 2, y: 3, width: 2, height: 2)
        symbolUV.addSubViewWithScaled(x: 3, y: 5, width: 5, height: 1)
        symbolUV.addSubViewWithScaled(x: 7, y: 6, width: 2, height: 2)
        symbolUV.addSubViewWithScaled(x: 7, y: 6, width: 2, height: 2)
        symbolUV.addSubViewWithScaled(x: 3, y: 8, width: 5, height: 1)
        symbolUV.addSubViewWithScaled(x: 2, y: 7, width: 2, height: 1)
        
        return symbolUV
    }
    
    func createSymbolB() -> ScaledPixelUIView {
        let symbolUV = ScaledPixelUIView(frame: CGRect(x: view.frame.width / 2.0, y: (view.frame.height - hSize) / 2.0, width: wSize, height: hSize), wRatio: wRatio, hRatio: hRatio)
        
        symbolUV.addSubViewWithScaled(x: 2, y: 2, width: 2, height: 7)
        symbolUV.addSubViewWithScaled(x: 4, y: 2, width: 4, height: 1)
        symbolUV.addSubViewWithScaled(x: 7, y: 3, width: 2, height: 2)
        symbolUV.addSubViewWithScaled(x: 4, y: 5, width: 4, height: 1)
        symbolUV.addSubViewWithScaled(x: 4, y: 8, width: 4, height: 1)
        symbolUV.addSubViewWithScaled(x: 7, y: 6, width: 2, height: 2)
        
        return symbolUV
    }

    override func viewDidLoad() {
        super.viewDidLoad()
       
        firstSymbolUV = createSymbolS()
        secondSymbolUV = createSymbolB()
        
        UIView.animate(withDuration: 1, delay: 1) {
            for subview in self.firstSymbolUV.subviews {
                subview.backgroundColor = .black
                subview.alpha = 1
            }
            
            for subview in self.secondSymbolUV.subviews {
                subview.backgroundColor = .black
                subview.alpha = 1
            }
        }
        
        view.addSubview(firstSymbolUV)
        view.addSubview(secondSymbolUV)
    }
    
}

