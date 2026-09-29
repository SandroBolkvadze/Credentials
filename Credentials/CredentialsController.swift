//
//  CredentialsController.swift
//  Credentials
//
//  Created by Sandro Bolkvadze on 2026-09-15.
//

import UIKit

struct SymbolBlock {
    let x: Double
    let y: Double
    let width: Double
    let height: Double
}

class CredentialsController: UIViewController {
    let sPositions = [
        SymbolBlock(x: 7, y: 3, width: 2, height: 1),
        SymbolBlock(x: 3, y: 2, width: 5, height: 1),
        SymbolBlock(x: 2, y: 3, width: 2, height: 2),
        SymbolBlock(x: 3, y: 5, width: 5, height: 1),
        SymbolBlock(x: 7, y: 6, width: 2, height: 2),
        SymbolBlock(x: 7, y: 6, width: 2, height: 2),
        SymbolBlock(x: 3, y: 8, width: 5, height: 1),
        SymbolBlock(x: 2, y: 7, width: 2, height: 1),
    ]

    let bPositions = [
        SymbolBlock(x: 2, y: 2, width: 2, height: 7),
        SymbolBlock(x: 4, y: 2, width: 4, height: 1),
        SymbolBlock(x: 7, y: 3, width: 2, height: 2),
        SymbolBlock(x: 4, y: 5, width: 4, height: 1),
        SymbolBlock(x: 4, y: 8, width: 4, height: 1),
        SymbolBlock(x: 7, y: 6, width: 2, height: 2),
    ]

    let wRatio = 1.0 / 11.0
    let hRatio = 1.0 / 12.0

    @IBOutlet var symbolView: UIView!
    @IBOutlet var controlView: UIView!

    @IBOutlet var horizontalSlider: UISlider!
    @IBOutlet var verticalSlider: UISlider!

    var symbolS: UIView!
    var symbolB: UIView!

    override func viewDidLoad() {
        super.viewDidLoad()

        initSymbols()
        initSliders()
    }

    func initSymbols() {
        let size = min(symbolView.frame.width / 2.0, symbolView.frame.height)

        symbolS = UIView()
        initSymbol(symbol: symbolS, positions: sPositions, x: symbolView.frame.width / 2.0 - size, y: (symbolView.frame.height - size) / 2.0, width: size, height: size)

        symbolB = UIView()
        initSymbol(symbol: symbolB, positions: bPositions, x: symbolView.frame.width / 2.0, y: (symbolView.frame.height - size) / 2.0, width: size, height: size)
    }

    func initSliders() {
        let size = min(symbolView.frame.width / 2.0, symbolView.frame.height)

        horizontalSlider.value = Float(size / (symbolView.frame.width / 2.0))
        verticalSlider.value = Float(size / symbolView.frame.height)
    }

    func initSymbol(symbol: UIView, positions: [SymbolBlock], x: Double, y: Double, width: Double, height: Double) {
        symbol.frame.origin.x = x
        symbol.frame.origin.y = y

        for _ in 0 ..< positions.count {
            symbol.addSubview(UIView())
        }

        rescaleSymbol(symbol: symbol, positions: positions, wSize: width, hSize: height)

        for subview in symbol.subviews {
            subview.backgroundColor = .black
        }

        symbolView.addSubview(symbol)
    }

    func rescaleSymbol(symbol: UIView, positions: [SymbolBlock], wSize: Double, hSize: Double) {
        symbol.frame.size.width = wSize
        symbol.frame.size.height = hSize

        for (i, subview) in symbol.subviews.enumerated() {
            subview.frame = CGRect(
                x: positions[i].x * wSize * wRatio,
                y: positions[i].y * hSize * hRatio,
                width: positions[i].width * wSize * wRatio,
                height: positions[i].height * hSize * hRatio
            )
        }
    }

    func paintSymbol(_ symbol: UIView) {
        for subview in symbol.subviews {
            subview.backgroundColor = UIColor(
                red: .random(in: 0 ... 1),
                green: .random(in: 0 ... 1),
                blue: .random(in: 0 ... 1),
                alpha: .random(in: 0.5 ... 1)
            )
        }
    }

    @IBAction func handleChangeColor(_: UIButton) {
        paintSymbol(symbolS)
        paintSymbol(symbolB)
    }

    @IBAction func handleHorizontalRescale(_ sender: UISlider) {
        let scaledWidth = CGFloat(sender.value) * symbolView.frame.width / 2.0

        symbolS.frame.origin.x = symbolView.frame.width / 2.0 - scaledWidth
        rescaleSymbol(symbol: symbolS, positions: sPositions, wSize: scaledWidth, hSize: symbolS.frame.height)

        symbolB.frame.origin.x = symbolView.frame.width / 2.0
        rescaleSymbol(symbol: symbolB, positions: bPositions, wSize: scaledWidth, hSize: symbolS.frame.height)
    }

    @IBAction func handleVerticalRescale(_ sender: UISlider) {
        let scaledHeight = CGFloat(sender.value) * symbolView.frame.height

        symbolS.frame.origin.y = (symbolView.frame.height - scaledHeight) / 2.0
        rescaleSymbol(symbol: symbolS, positions: sPositions, wSize: symbolS.frame.width, hSize: scaledHeight)

        symbolB.frame.origin.y = (symbolView.frame.height - scaledHeight) / 2.0
        rescaleSymbol(symbol: symbolB, positions: bPositions, wSize: symbolS.frame.width, hSize: scaledHeight)
    }
}
