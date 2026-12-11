extension NL.BWB {
    @frozen public enum Kind: Sendable, Hashable, CaseIterable {
        case regulation
        case treaty
    }
}

extension NL.BWB.Kind {
    public var letter: Character {
        switch self {
        case .regulation: "R"
        case .treaty: "V"
        }
    }
}
