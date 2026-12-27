import Amazon_SSM
import Amazon_SSM_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Synchronization
import Testing

@Suite struct `Amazon.SSM.API Tests` {}

extension `Amazon.SSM.API Tests` {
    @Test(arguments: try Example.all())
    func `each request and reply of the model is read and written as Amazon states it`(example: Example) async throws {
        // SAFETY: a Mutex, not an actor: it guards one short write and one read of these bytes, none across an await; no atomic holds them.
        let sent = Mutex<[Byte]>([])
        var reply: [UInt8] = []
        if let output = example.output { try JSON.coder.serialize(output, into: &reply) }
        let answered = reply.map(Byte.init(bitPattern:))
        let ssm = Amazon.SSM.API(sending: { (request: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            sent.withLock { $0 = request.content ?? [] }
            return HTTP.Router.Response(status: .ok, headers: [], content: answered)
        })
        var input: [UInt8] = []
        try JSON.coder.serialize(example.input, into: &input)
        var asked = try Amazon.SSM.API.router.request(for: .getParameter(.init(name: "")))
        let target = HTTP.Field.Name(unchecked: "X-Amz-Target")
        asked.headers.remove(target)
        asked.headers.append(HTTP.Field(name: target, value: .init(unchecked: "AmazonSSM.\(example.operation)")))
        asked.content = input.map(Byte.init(bitPattern:))

        let answer = await HTTP.answer(asked, with: ssm)

        #expect(try Example.members(sent.withLock { $0 }) == Example.flat(example.input).sorted())
        #expect(answer.status == (example.output == Optional<JSON>.none ? .noContent : .ok))
        if let output = example.output { #expect(try Example.members(answer.content) == Example.flat(output).sorted()) }
    }

    @Test
    func `the model gives examples of two operations`() throws {
        let examples = try Example.all()

        #expect(examples.count == 2)
        #expect(Set(examples.map(\.operation)) == ["ListNodesSummary", "StartExecutionPreview"])
    }

    @Test
    func `a call with members of every kind is read back as it was written`() throws {
        let calls: [Amazon.SSM.API.Call] = [
            .getParameter(.init(name: "/demo/key", withDecryption: true)),
            .getParametersByPath(.init(path: "/demo", recursive: true, maxResults: 10)),
            .sendCommand(.init(documentName: "AWS-RunShellScript", instanceIds: ["i-0123456789abcdef0"], parameters: ["commands": ["uptime"]])),
            .putParameter(.init(name: "/demo/key", value: "value", tags: [.init(key: "Project", value: "a b")])),
        ]
        for call in calls { #expect(try Amazon.SSM.API.Laws.reads(call)) }
    }

    @Test
    func `each address of a region is the one the model's rules give`() {
        #expect(Amazon.SSM.origin(region: "eu-west-1") == "https://ssm.eu-west-1.amazonaws.com")
        #expect(Amazon.SSM.dualStackOrigin(region: "eu-west-1") == "https://ssm.eu-west-1.api.aws")
        #expect(Amazon.SSM.fipsOrigin(region: "us-east-1") == "https://ssm-fips.us-east-1.amazonaws.com")
        #expect(Amazon.SSM.fipsDualStackOrigin(region: "us-east-1") == "https://ssm-fips.us-east-1.api.aws")
    }
}
