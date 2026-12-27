import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeAutomationStepExecutionsResult: Hashable, Sendable, JSON.Coded {
        @Named("StepExecutions")
        public var stepExecutions: [Amazon.SSM.StepExecution]?
        @Named("NextToken")
        public var nextToken: String?

        public init(stepExecutions: [Amazon.SSM.StepExecution]? = nil, nextToken: String? = nil) {
            self.stepExecutions = stepExecutions
            self.nextToken = nextToken
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchOrchestratorFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String?
        @Named("Values")
        public var values: [String]?

        public init(key: String? = nil, values: [String]? = nil) {
            self.key = key
            self.values = values
        }
    }
}
