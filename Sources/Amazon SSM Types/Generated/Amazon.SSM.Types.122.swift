import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTagsForResourceResult: Hashable, Sendable, JSON.Coded {
        @Named("TagList")
        public var tagList: [Amazon.SSM.Tag]?

        public init(tagList: [Amazon.SSM.Tag]? = nil) {
            self.tagList = tagList
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComplianceExecutionSummary: Hashable, Sendable, JSON.Coded {
        @Named("ExecutionTime")
        public var executionTime: Double
        @Named("ExecutionId")
        public var executionId: String?
        @Named("ExecutionType")
        public var executionType: String?

        public init(executionTime: Double, executionId: String? = nil, executionType: String? = nil) {
            self.executionTime = executionTime
            self.executionId = executionId
            self.executionType = executionType
        }
    }
}
