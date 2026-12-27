import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMaintenanceWindowExecutionTasksResult: Hashable, Sendable, JSON.Coded {
        @Named("WindowExecutionTaskIdentities")
        public var windowExecutionTaskIdentities: [Amazon.SSM.MaintenanceWindowExecutionTaskIdentity]?
        @Named("NextToken")
        public var nextToken: String?

        public init(windowExecutionTaskIdentities: [Amazon.SSM.MaintenanceWindowExecutionTaskIdentity]? = nil, nextToken: String? = nil) {
            self.windowExecutionTaskIdentities = windowExecutionTaskIdentities
            self.nextToken = nextToken
        }
    }
}
