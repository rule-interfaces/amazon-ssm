import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgressCounters: Hashable, Sendable, JSON.Coded {
        @Named("TotalSteps")
        public var totalSteps: Int32?
        @Named("SuccessSteps")
        public var successSteps: Int32?
        @Named("FailedSteps")
        public var failedSteps: Int32?
        @Named("CancelledSteps")
        public var cancelledSteps: Int32?
        @Named("TimedOutSteps")
        public var timedOutSteps: Int32?

        public init(totalSteps: Int32? = nil, successSteps: Int32? = nil, failedSteps: Int32? = nil, cancelledSteps: Int32? = nil, timedOutSteps: Int32? = nil) {
            self.totalSteps = totalSteps
            self.successSteps = successSteps
            self.failedSteps = failedSteps
            self.cancelledSteps = cancelledSteps
            self.timedOutSteps = timedOutSteps
        }
    }
}
