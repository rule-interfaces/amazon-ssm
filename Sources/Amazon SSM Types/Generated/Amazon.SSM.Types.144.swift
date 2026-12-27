import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminateSessionResponse: Hashable, Sendable, JSON.Coded {
        @Named("SessionId")
        public var sessionId: String?

        public init(sessionId: String? = nil) {
            self.sessionId = sessionId
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnlabelParameterVersionResult: Hashable, Sendable, JSON.Coded {
        @Named("RemovedLabels")
        public var removedLabels: [String]?
        @Named("InvalidLabels")
        public var invalidLabels: [String]?

        public init(removedLabels: [String]? = nil, invalidLabels: [String]? = nil) {
            self.removedLabels = removedLabels
            self.invalidLabels = invalidLabels
        }
    }
}
