//
//  Match.swift
//  BKMatch
//
//  Represents a basketball match
//

import Foundation

struct Match: Identifiable, Codable {
    let id: UUID
    var myTeam: Team
    var opponentTeam: Team
    var shots: [Shot]
    var startTime: Date
    var elapsedTime: TimeInterval
    var isRunning: Bool

    init(myTeam: Team, opponentTeam: Team) {
        self.id = UUID()
        self.myTeam = myTeam
        self.opponentTeam = opponentTeam
        self.shots = []
        self.startTime = Date()
        self.elapsedTime = 0
        self.isRunning = false
    }

    // Score calculation
    func score(for team: Team) -> Int {
        shots.filter { $0.teamId == team.id }
            .reduce(0) { $0 + $1.points }
    }

    // Statistics
    func shotsMade(for team: Team, type: ShotType? = nil) -> Int {
        var filtered = shots.filter { $0.teamId == team.id && $0.result == .made }
        if let type = type {
            filtered = filtered.filter { $0.type == type }
        }
        return filtered.count
    }

    func shotsAttempted(for team: Team, type: ShotType? = nil) -> Int {
        var filtered = shots.filter { $0.teamId == team.id }
        if let type = type {
            filtered = filtered.filter { $0.type == type }
        }
        return filtered.count
    }

    func shootingPercentage(for team: Team, type: ShotType? = nil) -> Double {
        let attempted = shotsAttempted(for: team, type: type)
        guard attempted > 0 else { return 0 }
        let made = shotsMade(for: team, type: type)
        return Double(made) / Double(attempted) * 100
    }
}
