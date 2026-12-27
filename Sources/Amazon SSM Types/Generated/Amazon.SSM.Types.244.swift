import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FailureDetails: Hashable, Sendable, JSON.Coded {
        @Named("FailureStage")
        public var failureStage: String?
        @Named("FailureType")
        public var failureType: String?
        @Named("Details")
        public var details: [String: [String]]?

        public init(failureStage: String? = nil, failureType: String? = nil, details: [String: [String]]? = nil) {
            self.failureStage = failureStage
            self.failureType = failureType
            self.details = details
        }
    }
}
