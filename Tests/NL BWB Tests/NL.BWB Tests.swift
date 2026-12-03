import NL_BWB
import Testing

enum `NL.BWB Tests` {}

extension `NL.BWB Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `NL.BWB Tests`.Test.Unit {

    @Test(arguments: ["BWBR0003045", "BWBR0001840", "BWBR0001854"])
    func `a national regulation is BWBR and seven digits`(text: String) throws {
        let bwb = try NL.BWB(text)
        #expect(bwb.value == text)
        #expect(bwb.kind == .regulation)
        #expect(bwb.description == text)
    }

    @Test
    func `a treaty is BWBV and seven digits`() throws {
        #expect(try NL.BWB("BWBV0001000").kind == .treaty)
        #expect(try NL.BWB("BWBV0005225").value == "BWBV0005225")
    }
}

extension `NL.BWB Tests`.Test.`Edge Case` {

    @Test
    func `length is checked before shape`() {
        #expect(throws: NL.BWB.Error.invalidLength(10)) { try NL.BWB("BWBR000304") }
        #expect(throws: NL.BWB.Error.invalidLength(12)) { try NL.BWB("BWBR 0003045") }
        #expect(throws: NL.BWB.Error.invalidLength(8)) { try NL.BWB("BWBW5113") }
        #expect(throws: NL.BWB.Error.invalidLength(0)) { try NL.BWB("") }
    }

    @Test
    func `the prefix is uppercase BWBR or BWBV`() {
        #expect(throws: NL.BWB.Error.invalidPrefix("bwbr")) { try NL.BWB("bwbr0003045") }
        #expect(throws: NL.BWB.Error.invalidPrefix("BWBX")) { try NL.BWB("BWBX0003045") }
        #expect(throws: NL.BWB.Error.invalidPrefix("CVDR")) { try NL.BWB("CVDR0003045") }
    }

    @Test
    func `the number is seven ASCII digits`() {
        #expect(throws: NL.BWB.Error.invalidCharacter) { try NL.BWB("BWBR000304A") }
        #expect(throws: NL.BWB.Error.invalidCharacter) { try NL.BWB("BWBR-003045") }
        #expect(throws: NL.BWB.Error.invalidLength(18)) { try NL.BWB("BWBR٠٠٠٣٠٤٥") }
    }
}
