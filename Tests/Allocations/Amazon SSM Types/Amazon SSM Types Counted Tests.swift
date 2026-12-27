#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_SSM_Types
    import Benchmark
    import Byte
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Failure of a call`() {
            Self.record("Amazon.SSM.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Amazon.SSM.Failure.unreachable(HTTP.Router.Error.mismatch))
            }
            Self.record("Amazon.SSM.Failure.unreadable(_:)", expected: 0) {
                Benchmark.consume(Amazon.SSM.Failure.unreadable(.mismatch))
            }
        }

        @Test
        func `Refusal without a document`() {
            let refusal = Amazon.SSM.Failure.refusal
            let refused = Amazon.SSM.Failure.refused(.badRequest, reason: nil)
            Self.record("Amazon.SSM.Failure.Refusal.parse(_:)", expected: 0) {
                var response = HTTP.Router.Response(status: .badRequest)
                do throws(HTTP.Router.Error) { Benchmark.consume(try refusal.parse(&response)) } catch {}
            }
            Self.record("Amazon.SSM.Failure.Refusal.serialize(_:into:)", expected: 0) {
                var response = HTTP.Router.Response(status: .ok)
                do throws(HTTP.Router.Error) { try refusal.serialize(refused, into: &response) } catch {}
                Benchmark.consume(response)
            }
        }

        @Test
        func `Choice read from a stream`() {
            let choice = Amazon.SSM.Alternatives<Int>(read: { _ in 0 }, write: { _ in JSON.object([]) })
            let content = "{}".utf8.map(Byte.init(bitPattern:))
            #expect(throws: Never.self) { try Self.parse(choice, from: content.span) }
            Self.record("Amazon.SSM.Alternatives.parse(_:)", expected: 0) {
                do throws(JSON.Error) { Benchmark.consume(try Self.parse(choice, from: content.span)) } catch {}
            }
        }

        static func parse(_ choice: Amazon.SSM.Alternatives<Int>, from content: borrowing Swift.Span<Byte>) throws(JSON.Error) -> Int {
            var stream = JSON.Span.Stream(content)
            return try choice.parse(&stream)
        }
    }
#endif
