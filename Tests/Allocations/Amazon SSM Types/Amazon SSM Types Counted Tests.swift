#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_SSM_Types
    import Benchmark
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Addresses of a region`() {
            Self.record("Amazon.SSM.origin(region:)", expected: 3) { Benchmark.consume(Amazon.SSM.origin()) }
            Self.record("Amazon.SSM.dualStackOrigin(region:)", expected: 2) { Benchmark.consume(Amazon.SSM.dualStackOrigin()) }
            Self.record("Amazon.SSM.fipsOrigin(region:)", expected: 3) { Benchmark.consume(Amazon.SSM.fipsOrigin()) }
            Self.record("Amazon.SSM.fipsDualStackOrigin(region:)", expected: 3) { Benchmark.consume(Amazon.SSM.fipsDualStackOrigin()) }
        }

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
    }
#endif
