import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartExecutionPreviewResponse: Hashable, Sendable, JSON.Coded {
        @Named("ExecutionPreviewId")
        public var executionPreviewId: String?

        public init(executionPreviewId: String? = nil) {
            self.executionPreviewId = executionPreviewId
        }
    }
}
