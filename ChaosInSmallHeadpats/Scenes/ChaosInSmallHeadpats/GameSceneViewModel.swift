//
//  GameSceneViewModel.swift
//  ChaosInSmallHeadpats
//
//  Created by Israel Gutiérrez Castillo on 18.6.2026.
//

import SpriteKit

class GameSceneViewModel {
    var matchedBalls = Set<Ball>()
    var balls = Set<Ball>()
    var ballType: (any BallType.Type)
    var difficulty: Difficulty
    var score = 0
    var scoreExponentialValue = 2.0
    
    init(
        ballType: (any BallType.Type),
        difficulty: Difficulty = .normal
    ) {
        self.ballType = ballType
        self.difficulty = difficulty
    }
    
    func createBalls(in view: UIView?) {
        guard
            let view
        else {
            return
        }
        
        let ball = Ball(type: KoaBallType.ball1, difficulty: difficulty)
        let ballRadius = ball.frame.width / 2
        
        for i in stride(from: ballRadius, to: view.bounds.width - ballRadius, by: ball.frame.width) {
            for j in stride(from: 200, to: view.bounds.height - ballRadius, by: ball.frame.height) {
                guard let ballType = ballType.allCases.randomElement() as? (any BallType)  else { continue }
                let ball = Ball(type: ballType, difficulty: difficulty)
                ball.position = CGPoint(x: i, y: j)
                ball.name = ballType.name
                
                ball.physicsBody = SKPhysicsBody(circleOfRadius: ballRadius)
                ball.physicsBody?.allowsRotation = true
                ball.physicsBody?.restitution = 0.01
                ball.physicsBody?.friction = 0
                
                balls.insert(ball)
            }
        }
    }
    
    func addBalls(to node: SKNode) {
        balls.forEach { node.addChild($0) }
    }
    
    func handleTappedBall(
        _ ball: Ball,
        in nodes: [SKNode]
    ) -> [SKEmitterNode?] {
        matchedBalls.removeAll(keepingCapacity: true)
        getMatches(from: ball, in: nodes)
        var particlesToAdd: [SKEmitterNode?] = []
        
        if matchedBalls.count >= 3 {
            score += Int(pow(scoreExponentialValue, Double(min(matchedBalls.count, 16))))
            matchedBalls.forEach {
                if let particles = $0.type.particles {
                    particles.position = $0.position
                    particlesToAdd.append(particles)
                    
                    let removeAfterDead = SKAction.sequence([
                        SKAction.wait(forDuration: 0.7),
                        SKAction.removeFromParent()
                    ])
                    particles.run(removeAfterDead)
                }
                $0.removeFromParent()
                balls.remove($0)
            }
        }
        return particlesToAdd
    }
    
    private func getMatches(
        from startBall: Ball,
        in nodes: [SKNode]
    ) {
        let matchWidth = startBall.frame.width * startBall.frame.width * 1.08
        
        for node in nodes {
            guard let ball = node as? Ball else { continue }
            guard ball.type.isEqual(to: startBall.type) else { continue }
            
            let dist = distance(from: startBall, to: ball)
            guard dist < matchWidth else { continue }
            
            if !matchedBalls.contains(ball) {
                matchedBalls.insert(ball)
                getMatches(from: ball, in: nodes)
            }
        }
    }
    
    func shouldShowRestart() -> Bool {
        guard
            balls.count <= (ballType.allCases.count * 3)
        else {
            return false
        }
        return shouldRestart()
    }
    
    private func shouldRestart() -> Bool {
        var ballTypes: [any BallType] = []
        
        for ball in balls {
            if !ballTypes.contains(where: { ballType in
                ballType.isEqual(to: ball.type)
            }) {
                ballTypes.append(ball.type)
            }
        }
        
        var numberOfBallsByType: [String: Int] = [:]
        for type in ballTypes {
            for ball in balls {
                if ball.type.isEqual(to: type) {
                    numberOfBallsByType[type.name] = (numberOfBallsByType[type.name] ?? 0) + 1
                }
            }
        }
        
        for (_, value) in numberOfBallsByType {
            if value >= 3 {
                return false
            }
        }
        return true
    }
    
    func restartLevel() {
        score = 0
        balls.forEach { $0.removeFromParent() }
        balls.removeAll(keepingCapacity: true)
        matchedBalls.removeAll()
    }
    
    private func distance(from: Ball, to: Ball) -> CGFloat {
        return (from.position.x - to.position.x) * (from.position.x - to.position.x) +
        (from.position.y - to.position.y) * (from.position.y - to.position.y)
    }
}
