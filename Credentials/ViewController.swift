//
//  ViewController.swift
//  Credentials
//
//  Created by Sandro Bolkvadze on 2026-09-15.
//

import UIKit

class ViewController: UIViewController {
    let wSize = 175.0
    let hSize = 175.0
    
    let wRatio = 1.0 / 11.0
    let hRatio = 1.0 / 12.0
    
    var firstSymbolUV:  UIView!
    var secondSymbolUV: UIView!
    
    func createSubview(x: Double, y: Double, width: Double, height: Double) -> UIView {
        return UIView(frame: CGRect(x: x * wRatio * wSize, y: y * hRatio * hSize, width: width * wRatio * wSize, height: height * hRatio * hSize))
    }
    
    func createUIViewS() -> UIView {
        let symbolUV = UIView(frame: CGRect(x: view.frame.width / 2.0 - wSize, y: (view.frame.height - hSize) / 2, width: wSize, height: hSize))
    
        symbolUV.addSubview(createSubview(x: 7, y: 3, width: 2, height: 1))
        symbolUV.addSubview(createSubview(x: 3, y: 2, width: 5, height: 1))
        symbolUV.addSubview(createSubview(x: 2, y: 3, width: 2, height: 2))
        symbolUV.addSubview(createSubview(x: 3, y: 5, width: 5, height: 1))
        symbolUV.addSubview(createSubview(x: 7, y: 6, width: 2, height: 2))
        symbolUV.addSubview(createSubview(x: 7, y: 6, width: 2, height: 2))
        symbolUV.addSubview(createSubview(x: 3, y: 8, width: 5, height: 1))
        symbolUV.addSubview(createSubview(x: 2, y: 7, width: 2, height: 1))
        
        return symbolUV
    }
    
    func createUIViewB() -> UIView {
        let symbolUV = UIView(frame: CGRect(x: view.frame.width / 2.0, y: (view.frame.height - hSize) / 2.0, width: wSize, height: hSize))
        
        symbolUV.addSubview(createSubview(x: 2, y: 2, width: 2, height: 7))
        symbolUV.addSubview(createSubview(x: 4, y: 2, width: 4, height: 1))
        symbolUV.addSubview(createSubview(x: 7, y: 3, width: 2, height: 2))
        symbolUV.addSubview(createSubview(x: 4, y: 5, width: 4, height: 1))
        symbolUV.addSubview(createSubview(x: 4, y: 8, width: 4, height: 1))
        symbolUV.addSubview(createSubview(x: 7, y: 6, width: 2, height: 2))
        
        return symbolUV
    }

    override func viewDidLoad() {
        super.viewDidLoad()
       
        firstSymbolUV = createUIViewS()
        secondSymbolUV = createUIViewB()
        
        for subview in self.firstSymbolUV.subviews {
            subview.backgroundColor = .black
        }
        
        for subview in self.secondSymbolUV.subviews {
            subview.backgroundColor = .black
        }
        
        view.addSubview(firstSymbolUV)
        view.addSubview(secondSymbolUV)
    }
    
}

