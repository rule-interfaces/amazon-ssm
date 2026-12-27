import Amazon_SSM
import Amazon_SSM_Test_Support
import Testing

@Suite struct `Amazon.SSM.API.Laws Tests` {}

extension `Amazon.SSM.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let request = Amazon.SSM.API.Request.GetParameter(name: "demo", withDecryption: true)
        let call: Amazon.SSM.API.Call = .getParameter(request)
        let sent = try Amazon.SSM.API.router.request(for: call).content
        let ssm = Amazon.SSM.API(sending: { (asked: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            guard asked.content == sent else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: "{\"Parameter\":{\"Value\":\"value\"}}".utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Amazon.SSM.API.Laws.reads(call))
        #expect(try await ssm.getParameter(request).parameter?.value == "value")
    }
}
