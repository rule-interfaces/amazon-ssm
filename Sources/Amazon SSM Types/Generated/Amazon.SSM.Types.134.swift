import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResumeSessionResponse: Hashable, Sendable, JSON.Coded {
        @Named("SessionId")
        public var sessionId: String?
        @Named("TokenValue")
        public var tokenValue: String?
        @Named("StreamUrl")
        public var streamUrl: String?

        public init(sessionId: String? = nil, tokenValue: String? = nil, streamUrl: String? = nil) {
            self.sessionId = sessionId
            self.tokenValue = tokenValue
            self.streamUrl = streamUrl
        }
    }
}
