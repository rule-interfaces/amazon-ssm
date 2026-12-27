#if HTTPClient
    import Amazon_SSM
    import Amazon_SSM_HTTP_Client
    import Amazon_Signature
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Amazon.SSM Tests` {}

    extension `Amazon.SSM Tests` {
        @Test
        func `a call goes to its region's address, signed for that region and for Systems Manager`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: bytes("{\"Parameter\":{\"Name\":\"demo\",\"Value\":\"value\"}}"))
            }
            let credential = Amazon.Signature.Credential(id: "AKIDEXAMPLE", secret: "wJalrXUtnFEMI/K7MDENG+bPxRfiCYEXAMPLEKEY", token: "session")
            let client = Amazon.SSM.client(credential: credential, region: "eu-west-1", now: { 1_440_938_160 }, over: network)
            let ssm = Amazon.SSM.API(over: client)

            let reply = try await ssm.getParameter(.init(name: "demo"))
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .post)
            #expect(request.target.reference == "https://ssm.eu-west-1.amazonaws.com/")
            #expect(request.headers[.contentType].first?.text == "application/x-amz-json-1.1")
            #expect(request.headers[.init(unchecked: "x-amz-target")].first?.text == "AmazonSSM.GetParameter")
            #expect(request.headers[.init(unchecked: "x-amz-date")].first?.text == "20150830T123600Z")
            #expect(request.headers[.init(unchecked: "x-amz-security-token")].first?.text == "session")
            let authorization = try #require(request.headers[.authorization].first?.text)
            #expect(authorization.hasPrefix("AWS4-HMAC-SHA256 Credential=AKIDEXAMPLE/20150830/eu-west-1/ssm/aws4_request, "))
            #expect(text(request.content) == "{\"Name\":\"demo\"}")
            #expect(reply.parameter == .init(name: "demo", value: "value"))
        }
    }
#endif
