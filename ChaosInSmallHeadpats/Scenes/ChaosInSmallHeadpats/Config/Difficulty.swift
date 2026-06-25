//
//  Difficulty.swift
//  ChaosInSmallHeadpats
//
//  Created by Israel Gutiérrez Castillo on 24.6.2026.
//

import Foundation

enum Difficulty {
    case easy
    case normal
    case hard
    
    var ballSizeScaleFactor: Double {
        switch self {
        case .easy:
            1.33
        case .normal:
            1
        case .hard:
            0.8
        }
    }
}
