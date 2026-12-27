import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMaintenanceWindowExecutionsResult: Hashable, Sendable, JSON.Coded {
        @Named("WindowExecutions")
        public var windowExecutions: [Amazon.SSM.MaintenanceWindowExecution]?
        @Named("NextToken")
        public var nextToken: String?

        public init(windowExecutions: [Amazon.SSM.MaintenanceWindowExecution]? = nil, nextToken: String? = nil) {
            self.windowExecutions = windowExecutions
            self.nextToken = nextToken
        }
    }
}
