//
//  Ball.swift
//  ChaosInSmallHeadpats
//
//  Created by Israel Gutiérrez Castillo on 5.6.2026.
//

import SpriteKit

class Ball: SKSpriteNode {
    let type: any BallType
    private let desiredSize = CGSize(width: 72, height: 72)
    
    init(type: any BallType, difficulty: Difficulty) {
        self.type = type

        let scaleFactor: CGFloat = difficulty.ballSizeScaleFactor
        let scaledSize = CGSize(
            width: desiredSize.width * scaleFactor,
            height: desiredSize.height * scaleFactor
        )
        
        let texture = SKTexture(imageNamed: type.imageName)
        super.init(texture: texture, color: .clear, size: scaledSize)
        
        let bgColor = type.color.withAlphaComponent(0.35)
        
        // Break UIColor/NSColor down into a vector of 4 Float values (RGBA)
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        bgColor.getRed(&r, green: &g, blue: &b, alpha: &a)

        let colorVector = vector_float4(Float(r), Float(g), Float(b), Float(a))
        circleCropShader.uniforms = [SKUniform(name: "u_bg_color", vectorFloat4: colorVector)]
        self.shader = circleCropShader
        
        // Add ring on top
        let radius = scaledSize.width / 2.0
        let lineWidth = 3.0 * scaleFactor
        let circumferenceLine = SKShapeNode(circleOfRadius: radius - (lineWidth / 2.0))
        circumferenceLine.strokeColor = type.color.withAlphaComponent(1.0)
        circumferenceLine.lineWidth = lineWidth
        circumferenceLine.zPosition = 1
        addChild(circumferenceLine)
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private let circleCropShader = SKShader(source: """
    void main() {
        // Get coordinate relative to the center of the sprite (-0.5 to 0.5)
        vec2 uv = v_tex_coord - vec2(0.5);
        
        // Calculate distance from center. If outside the circle, discard pixel entirely
        if (length(uv) > 0.5) {
            discard;
        }
        
        // Fetch the raw square texture pixel
        vec4 textureColor = texture2D(u_texture, v_tex_coord);
        
        // 1. Core SpriteKit Fix: Convert background color inputs to premultiplied alpha format
        vec4 premultipliedBG = vec4(u_bg_color.rgb * u_bg_color.a, u_bg_color.a);
        
        // 2. Blend the texture directly on top of the corrected background color layout
        // (Using standard GLSL linear interpolation based on the asset's alpha channel)
        vec4 finalColor = mix(premultipliedBG, textureColor, textureColor.a);
        
        gl_FragColor = finalColor;
    }
    """)
    
}
