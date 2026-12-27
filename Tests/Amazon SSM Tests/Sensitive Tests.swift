import Amazon_SSM
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Sensitive Tests` {}

extension `Sensitive Tests` {
    static let secret = "hunter2"

    static func answered(_ body: String) -> Amazon.SSM.API {
        Amazon.SSM.API(sending: { _ in HTTP.Router.Response(status: .ok, headers: [], content: bytes(body)) })
    }

    static func expectHidden(_ value: Any, _ location: SourceLocation = #_sourceLocation) {
        for text in printed(value) {
            #expect(!text.contains(secret), sourceLocation: location)
            #expect(text.contains("hidden"), sourceLocation: location)
        }
    }

    @Test
    func `a request that holds a sensitive value prints none of it`() {
        let calls: [Amazon.SSM.API.Call] = [
            .putParameter(.init(name: "demo", value: Self.secret)),
            .sendCommand(.init(documentName: "demo", parameters: ["commands": [Self.secret]])),
            .createMaintenanceWindow(.init(name: "demo", schedule: "rate(1 day)", duration: 1, cutoff: 0, allowUnassociatedTargets: false, description: Self.secret)),
        ]
        for call in calls {
            Self.expectHidden(call)
            #expect(String(describing: call).contains("demo"))
        }
    }

    @Test
    func `a reply that holds a sensitive value gives it, and prints none of it`() async throws {
        let parameter = "{\"Name\":\"demo\",\"Value\":\"\(Self.secret)\"}"
        let one = try await Self.answered("{\"Parameter\":\(parameter)}").getParameter(.init(name: "demo"))
        #expect(one.parameter?.value == Self.secret)
        Self.expectHidden(one)

        let many = try await Self.answered("{\"Parameters\":[\(parameter)]}").getParameters(.init(names: ["demo"]))
        #expect(many.parameters?.first?.value == Self.secret)
        Self.expectHidden(many)

        let token = try await Self.answered(
            "{\"Credentials\":{\"AccessKeyId\":\"id\",\"SecretAccessKey\":\"\(Self.secret)\",\"SessionToken\":\"\(Self.secret)\",\"ExpirationTime\":1}}"
        ).getAccessToken(.init(accessRequestId: "demo"))
        #expect(token.credentials?.secretAccessKey == Self.secret)
        Self.expectHidden(token)
    }

    @Test
    func `a reply that cannot be read throws a failure without its words`() async throws {
        let ssm = Self.answered("{\"Parameter\":{\"Name\":4,\"Value\":\"\(Self.secret)\"}}")
        do throws(Amazon.SSM.Failure) {
            _ = try await ssm.getParameter(.init(name: "demo"))
            Issue.record("the reply was read")
        } catch {
            #expect(error == .unreadable)
            for text in printed(error) { #expect(!text.contains(Self.secret)) }
        }
    }
}
