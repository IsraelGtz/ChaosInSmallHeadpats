//
//  GameScene.swift
//  ChaosInSmallHeadpats
//
//  Created by Israel Gutiérrez Castillo on 5.6.2026.
//

import CoreMotion
import GameplayKit
import SpriteKit

final class GameScene: SKScene {
    private var motionManager: CMMotionManager?
    private var scoreLabel = SKLabelNode(fontNamed: "Minecraft")
    private var restartLabel: SKLabelNode? = nil
    private var matchedBalls = Set<Ball>()
    private var balls = Set<Ball>()
    
    private let scoreLabelLeadingMargin = 20.0
    
    // Properties used for property injection
    var viewModel: GameSceneViewModel!
    
    override func didMove(to view: SKView) {
        loadBackground()
        loadScoreLabel()
        loadRestartLabel()
        shouldShowRestartLabel(false)
        loadEdges()
        loadBalls()
        startAccelerometer()
    }
    
    override func update(_ currentTime: TimeInterval) {
        if let accelerometerData = motionManager?.accelerometerData {
            physicsWorld.gravity = CGVector(dx: accelerometerData.acceleration.x * 50, dy: accelerometerData.acceleration.y * 50)
        }
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesEnded(touches, with: event)
        handleTouchIn(position: touches.first?.location(in: self))
    }
    
    private func handleTouchIn(position: CGPoint?) {
        guard let position else { return }
        
        if let tappedBall = nodes(at: position).first(where: { $0 is Ball }) as? Ball {
            handleTappedBall(tappedBall)
            updateScoreLabel()
            adaptScoreLabelWidth()
            shouldShowRestartLabel(viewModel.shouldShowRestart())
        } else
        if let label = nodes(at: position).first(where: { $0 is SKLabelNode? }) as? SKLabelNode,
           label == restartLabel {
            handleTappedRestartLabel()
        }
    }
    
    //Remove the tapped ball and the balls of the same type around it if needed
    //Add particles for the removed elements
    private func handleTappedBall(_ ball: Ball) {
        let particlesToShowWhenBallsDisappear = viewModel.handleTappedBall(ball, in: children)
        particlesToShowWhenBallsDisappear.compactMap{$0}.forEach{addChild($0)}
    }
        
    private func handleTappedRestartLabel() {
        shouldShowRestartLabel(false)
        viewModel.restartLevel()
        updateScore()
        adaptScoreLabelWidth()
        viewModel.createBalls(in: view)
        viewModel.addBalls(to: self)
    }
    
    private func loadBackground() {
        let background = SKSpriteNode(color: .systemGray6, size: frame.size)
        background.position = CGPoint(x: frame.midX, y: frame.midY)
        background.alpha = 0.5
        background.zPosition = -1
        addChild(background)
    }
    
    private func loadScoreLabel() {
        scoreLabel = createLabel(
            text: "SCORE: 0",
            position: .init(x: scoreLabelLeadingMargin, y: 20),
            zPosition: 10
        )
        scoreLabel.xScale = 1.0
        addChild(scoreLabel)
    }
    
    private func loadBalls() {
        viewModel.createBalls(in: view)
        viewModel.addBalls(to: self)
    }
    
    private func loadEdges() {
        physicsBody = SKPhysicsBody(
            edgeLoopFrom: frame.inset(
                by: .init(top: 100, left: 0, bottom: 0, right: 0)
            )
        )
    }

    private func startAccelerometer() {
        motionManager = CMMotionManager()
        motionManager?.startAccelerometerUpdates()
    }
        
    private func createLabel(
        text: String,
        position: CGPoint,
        zPosition: CGFloat,
        size: CGFloat = 60
    ) -> SKLabelNode {
        let label = SKLabelNode(fontNamed: "Minecraft")
        label.fontSize = size
        label.position = position
        label.text = text
        label.zPosition = zPosition
        label.horizontalAlignmentMode = .left
        return label
    }
        
    private func loadRestartLabel() {
        guard let center = view?.center else { return }
        let restartLabel = createLabel(
            text: "RESTART",
            position: center,
            zPosition: 20,
            size: 50
        )
        restartLabel.position = CGPoint(x: center.x - restartLabel.frame.width/2, y: center.y)
        addChild(restartLabel)
        self.restartLabel = restartLabel
    }
    
    private func updateScoreLabel() {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        let formattedScore = formatter.string(from: viewModel.score as NSNumber) ?? "0"
        scoreLabel.text = "SCORE: \(formattedScore)"
    }
    
    private func adaptScoreLabelWidth() {
        guard let view else { return }
        let maxWidth = view.frame.width - (scoreLabelLeadingMargin * 2)
        if scoreLabel.frame.size.width > maxWidth {
            scoreLabel.xScale = maxWidth / scoreLabel.frame.size.width
        }
    }
    
    private func shouldShowRestartLabel(_ isShown: Bool) {
        self.restartLabel?.alpha = isShown ? 1 : 0
    }
}
