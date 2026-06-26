//
//  GifExtractor.swift
//  ChaosInSmallHeadpats
//
//  Created by Israel Gutiérrez Castillo on 25.6.2026.
//

import SpriteKit

enum GifExtractor {
    public static func setupAnimatedGifSprite(
        named gifName: String,
        timePerFrame: CGFloat = 0.2
    ) -> SKSpriteNode {
        let frames = extractFrame(from: gifName)

        let sprite = SKSpriteNode(texture: frames.first)

        let animationAction = SKAction.animate(with: frames, timePerFrame: timePerFrame)
        let waitAction = SKAction.wait(forDuration: 5)
        let sequence = SKAction.sequence([animationAction, waitAction])
        let repeatAction = SKAction.repeatForever(sequence)
        sprite.run(repeatAction)

        return sprite
    }

    private static func extractFrame(from gifName: String) -> [SKTexture] {
        guard
            let url = Bundle.main.url(forResource: gifName, withExtension: "gif"),
            let source = CGImageSourceCreateWithURL(url as CFURL, nil)
        else {
            return []
        }

        let count = CGImageSourceGetCount(source)
        var frames: [SKTexture] = []

        for i in 0 ..< count {
            if let cgImage = CGImageSourceCreateImageAtIndex(source, i, nil) {
                let texture = SKTexture(cgImage: cgImage)
                frames.append(texture)
            }
        }
        return frames
    }
}
