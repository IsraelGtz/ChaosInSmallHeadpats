//
//  BallType.swift
//  ChaosInSmallHeadpats
//
//  Created by Israel Gutiérrez Castillo on 8.6.2026.
//


import SpriteKit

protocol BallType: CaseIterable {
    var name: String { get }
    var imageName: String { get }
    var color: UIColor { get }
    var particles: SKEmitterNode? { get }
    
    func isEqual(to other: any BallType) -> Bool
}

extension BallType where Self: Equatable {
    func isEqual(to other: any BallType) -> Bool {
        guard let otherAsSelf = other as? Self else { return false }
        return self == otherAsSelf
    }
}

extension BallType {
    func getParticles(name: String) -> SKEmitterNode? {
        let particles = SKEmitterNode(fileNamed: name)
        particles?.particleColorSequence = nil
        particles?.particleColorBlendFactor = 1.0
        particles?.particleColor = SKColor(cgColor: color.cgColor)
        return particles
    }
}
