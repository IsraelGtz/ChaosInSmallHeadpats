//
//  MenuScene.swift
//  ChaosInSmallHeadpats
//
//  Created by Israel Gutiérrez Castillo on 18.6.2026.
//

import GameplayKit
import SpriteKit

class MenuScene: SKScene {
    override func didMove(to _: SKView) {
        backgroundColor = .black
        addChild(titleLabel)
        addChild(playButton)

        guard let koaGif else { return }
        addChild(koaGif)
    }

    override func touchesBegan(_ touches: Set<UITouch>, with _: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)

        let tappedNodes = nodes(at: location)
        for node in tappedNodes {
            switch node.name {
            case "playButton":
                presentGameScene()
            default:
                break
            }
        }
    }

    private func presentGameScene() {
        guard
            let scene = GKScene(fileNamed: "GameScene"),
            let sceneNode = scene.rootNode as? GameScene
        else {
            return
        }

        sceneNode.viewModel = .init(ballType: KoaBallType.self, difficulty: .hard)
        sceneNode.scaleMode = .resizeFill // Scale mode to scale to fit the window
        let transition = SKTransition.doorsOpenHorizontal(withDuration: 0.5)
        view?.presentScene(sceneNode, transition: transition)
    }
}
