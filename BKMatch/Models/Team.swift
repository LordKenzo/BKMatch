//
//  Team.swift
//  BKMatch
//
//  Represents a basketball team
//

import Foundation

enum TeamSide: String, Codable {
    case top
    case bottom
    case none
}

struct Team: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var isMyTeam: Bool
    var side: TeamSide

    init(id: UUID = UUID(), name: String, isMyTeam: Bool = false, side: TeamSide = .none) {
        self.id = id
        self.name = name
        self.isMyTeam = isMyTeam
        self.side = side
    }

    static func == (lhs: Team, rhs: Team) -> Bool {
        lhs.id == rhs.id
    }
}
