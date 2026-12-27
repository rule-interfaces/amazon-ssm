import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetsSummary: Hashable, Sendable, JSON.Coded {
        @Named("TotalCount")
        public var totalCount: Int32?
        @Named("StartedCount")
        public var startedCount: Int32?
        @Named("CompletedCount")
        public var completedCount: Int32?
        @Named("SuccessfulCount")
        public var successfulCount: Int32?
        @Named("FailedCount")
        public var failedCount: Int32?

        public init(totalCount: Int32? = nil, startedCount: Int32? = nil, completedCount: Int32? = nil, successfulCount: Int32? = nil, failedCount: Int32? = nil) {
            self.totalCount = totalCount
            self.startedCount = startedCount
            self.completedCount = completedCount
            self.successfulCount = successfulCount
            self.failedCount = failedCount
        }
    }
}
