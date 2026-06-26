//
//  MenuScene+Extension.swift
//  ChaosInSmallHeadpats
//
//  Created by Israel Gutiérrez Castillo on 24.6.2026.
//

import SpriteKit

extension MenuScene {
    var titleLabel: SKLabelNode {
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.alignment = .center
        let font = UIFont(name: "Helvetica-Bold", size: 48) ?? UIFont.systemFont(ofSize: 48)
        let attributes: [NSAttributedString.Key: Any] = [
            .font: font,
            .foregroundColor: UIColor.white,
            .paragraphStyle: paragraphStyle,
        ]
        let titleLabel = SKLabelNode()
        titleLabel.attributedText = NSAttributedString(string: "Chaos in small headpats", attributes: attributes)
        titleLabel.numberOfLines = 0
        titleLabel.preferredMaxLayoutWidth = 350
        titleLabel.lineBreakMode = .byWordWrapping
        titleLabel.position = CGPoint(x: frame.midX, y: frame.midY + 100)
        return titleLabel
    }

    var playButton: SKLabelNode {
        let playButton = SKLabelNode(fontNamed: "Helvetica")
        playButton.text = "PLAY"
        playButton.fontSize = 32
        playButton.fontColor = .green
        playButton.name = "playButton"
        playButton.position = CGPoint(x: frame.midX, y: frame.midY)
        return playButton
    }

    var koaGif: SKSpriteNode? {
        guard let center = view?.center else { return nil }

        let animatedSprite = GifExtractor.setupAnimatedGifSprite(
            named: "peekingKoa",
            timePerFrame: 0.2
        )
        animatedSprite.setScale(0.33)
        animatedSprite.position = CGPoint(x: center.x, y: (animatedSprite.size.height / 2) + 15)
        return animatedSprite
    }
}
