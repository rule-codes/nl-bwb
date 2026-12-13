#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import NL_BWB
    import Testing

    extension Allocations {
        @Test
        func `NL.BWB.init(_:)`() {
            Self.record("NL.BWB.init(_:)", expected: 0) {
                do { Benchmark.consume(try NL.BWB("BWBR0003045")) } catch {}
            }
        }

        @Test
        func `NL.BWB.description`() throws {
            let bwb = try NL.BWB("BWBR0003045")
            Self.record("NL.BWB.description", expected: 0) { Benchmark.consume(bwb.description) }
        }
    }
#endif
