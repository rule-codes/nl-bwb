extension NL.BWB {
    public init(_ text: some StringProtocol) throws(NL.BWB.Error) {
        let bytes = text.utf8
        let count = bytes.count
        guard count == 11 else {
            throw .invalidLength(count)
        }
        let prefix = String(decoding: bytes.prefix(4), as: UTF8.self)
        guard let kind = NL.BWB.Kind.allCases.first(where: { "BWB" + String($0.letter) == prefix }) else {
            throw .invalidPrefix(prefix)
        }
        guard bytes.dropFirst(4).allSatisfy({ $0 >= UInt8(ascii: "0") && $0 <= UInt8(ascii: "9") }) else {
            throw .invalidCharacter
        }
        self.value = String(text)
        self.kind = kind
    }
}

extension NL.BWB: CustomStringConvertible {
    public var description: String { value }
}
