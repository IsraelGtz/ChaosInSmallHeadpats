//
//  KoaBallType.swift
//  ChaosInSmallHeadpats
//
//  Created by Israel Gutiérrez Castillo on 8.6.2026.
//

import SpriteKit

enum KoaBallType: BallType, Equatable {
    case ball1
    case ball2
    case ball3
    case ball4
    case ball5
    
    var imageName: String {
        switch self {
        case .ball1:
            "koa1"
        case .ball2:
            "koa2"
        case .ball3:
            "koa3"
        case .ball4:
            "koa4"
        case .ball5:
            "koa5"
        }
    }
    
    //TODO: Update this if needed
    var name: String {
        self.imageName
    }
    
    var color: UIColor {
        switch self {
        case .ball1:
            .cyan
        case .ball2:
            .blue
        case .ball3:
            .orange
        case .ball4:
            .red
        case .ball5:
            .green
        }
    }
    
    var particles: SKEmitterNode? {
        switch self {
        case .ball1:
            getParticles(name: "Explosion_tail")
        case .ball2:
            getParticles(name: "Explosion_tail")
        case .ball3:
            getParticles(name: "Explosion_tail")
        case .ball4:
            getParticles(name: "Explosion_anger")
        case .ball5:
            getParticles(name: "Explosion_tail")
        }
    }
}
