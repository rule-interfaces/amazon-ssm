#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_SSM_Types
    import Benchmark
    import Byte
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            do {
                let bytes = [Byte](utf8: "1")
                let coder = Amazon.SSM.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                Self.record("Amazon.SSM.Alternatives.parse(_:)", expected: 0) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Amazon.SSM.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                let value = Swift.Int64(1)
                var buffer = Amazon.SSM.Alternatives<Swift.Int64>.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Amazon.SSM.Alternatives.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
