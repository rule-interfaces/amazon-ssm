import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMaintenanceWindowExecutionTaskInvocationsResult: Hashable, Sendable, JSON.Coded {
        @Named("WindowExecutionTaskInvocationIdentities")
        public var windowExecutionTaskInvocationIdentities: [Amazon.SSM.MaintenanceWindowExecutionTaskInvocationIdentity]?
        @Named("NextToken")
        public var nextToken: String?

        public init(windowExecutionTaskInvocationIdentities: [Amazon.SSM.MaintenanceWindowExecutionTaskInvocationIdentity]? = nil, nextToken: String? = nil) {
            self.windowExecutionTaskInvocationIdentities = windowExecutionTaskInvocationIdentities
            self.nextToken = nextToken
        }
    }
}
