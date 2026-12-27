import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeAutomationExecutionsResult: Hashable, Sendable, JSON.Coded {
        @Named("AutomationExecutionMetadataList")
        public var automationExecutionMetadataList: [Amazon.SSM.AutomationExecutionMetadata]?
        @Named("NextToken")
        public var nextToken: String?

        public init(automationExecutionMetadataList: [Amazon.SSM.AutomationExecutionMetadata]? = nil, nextToken: String? = nil) {
            self.automationExecutionMetadataList = automationExecutionMetadataList
            self.nextToken = nextToken
        }
    }
}
