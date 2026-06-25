//
//  GameViewController.swift
//  ChaosInSmallHeadpats
//
//  Created by Israel Gutiérrez Castillo on 5.6.2026.
//

import UIKit
import SpriteKit
import GameplayKit

class GameViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
 
        if let sceneView = self.view as? SKView {
            let menuScene = MenuScene(size: sceneView.bounds.size)
            menuScene.scaleMode = .aspectFill
            sceneView.presentScene(menuScene)
            sceneView.ignoresSiblingOrder = true
            sceneView.showsFPS = true
            sceneView.showsNodeCount = true
        }
    }

    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        if UIDevice.current.userInterfaceIdiom == .phone {
            return .allButUpsideDown
        } else {
            return .allButUpsideDown
        }
    }

    override var prefersStatusBarHidden: Bool {
        return true
    }
}
