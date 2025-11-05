//
//  Shot.swift
//  BKMatch
//
//  Represents a single shot attempt
//

import Foundation
import CoreGraphics

enum ShotType: String, Codable {
    case twoPoint = "2PT"
    case threePoint = "3PT"
}

enum ShotResult: String, Codable {
    case made = "Made"
    case missed = "Missed"
}

struct Shot: Identifiable, Codable {
    let id: UUID
    let timestamp: Date
    let type: ShotType
    let result: ShotResult
    let position: CGPoint
    let teamId: UUID

    init(type: ShotType, result: ShotResult, position: CGPoint, teamId: UUID) {
        self.id = UUID()
        self.timestamp = Date()
        self.type = type
        self.result = result
        self.position = position
        self.teamId = teamId
    }

    var points: Int {
        guard result == .made else { return 0 }
        return type == .threePoint ? 3 : 2
    }
}
