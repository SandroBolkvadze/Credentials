//
//  ViewController.swift
//  Credentials
//
//  Created by Sandro Bolkvadze on 2026-09-15.
//

import UIKit

class ScaledUIView: UIView {
    var wRatio = 0.0
    var hRatio = 0.0
    
    convenience init(frame: CGRect, wRatio: Double, hRatio: Double) {
        self.init(frame: frame)
        self.wRatio = wRatio
        self.hRatio = hRatio
    }
    
    func addSubviewWithScaled(x: Double, y: Double, width: Double, height: Double) {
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
    
    func createUIViewS() -> ScaledUIView {
        let symbolUV = ScaledUIView(frame: CGRect(x: view.frame.width / 2.0 - wSize, y: (view.frame.height - hSize) / 2, width: wSize, height: hSize), wRatio: wRatio, hRatio: hRatio)
    
        symbolUV.addSubviewWithScaled(x: 7, y: 3, width: 2, height: 1)
        symbolUV.addSubviewWithScaled(x: 3, y: 2, width: 5, height: 1)
        symbolUV.addSubviewWithScaled(x: 2, y: 3, width: 2, height: 2)
        symbolUV.addSubviewWithScaled(x: 3, y: 5, width: 5, height: 1)
        symbolUV.addSubviewWithScaled(x: 7, y: 6, width: 2, height: 2)
        symbolUV.addSubviewWithScaled(x: 7, y: 6, width: 2, height: 2)
        symbolUV.addSubviewWithScaled(x: 3, y: 8, width: 5, height: 1)
        symbolUV.addSubviewWithScaled(x: 2, y: 7, width: 2, height: 1)
        
        return symbolUV
    }
    
    func createUIViewB() -> ScaledUIView {
        let symbolUV = ScaledUIView(frame: CGRect(x: view.frame.width / 2.0, y: (view.frame.height - hSize) / 2.0, width: wSize, height: hSize), wRatio: wRatio, hRatio: hRatio)
        
        symbolUV.addSubviewWithScaled(x: 2, y: 2, width: 2, height: 7)
        symbolUV.addSubviewWithScaled(x: 4, y: 2, width: 4, height: 1)
        symbolUV.addSubviewWithScaled(x: 7, y: 3, width: 2, height: 2)
        symbolUV.addSubviewWithScaled(x: 4, y: 5, width: 4, height: 1)
        symbolUV.addSubviewWithScaled(x: 4, y: 8, width: 4, height: 1)
        symbolUV.addSubviewWithScaled(x: 7, y: 6, width: 2, height: 2)
        
        return symbolUV
    }

    override func viewDidLoad() {
        super.viewDidLoad()
       
        firstSymbolUV = createUIViewS()
        secondSymbolUV = createUIViewB()
        
        for subview in self.firstSymbolUV.subviews {
            subview.backgroundColor = .black
            subview.alpha = 1
        }
        
        for subview in self.secondSymbolUV.subviews {
            subview.backgroundColor = .black
            subview.alpha = 1
        }
        
        view.addSubview(firstSymbolUV)
        view.addSubview(secondSymbolUV)
    }
    
}

