extension NL.BWB {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalidLength(Int)
        case invalidPrefix(String)
        case invalidCharacter
    }
}

extension NL.BWB.Error: Swift.Hashable {}
