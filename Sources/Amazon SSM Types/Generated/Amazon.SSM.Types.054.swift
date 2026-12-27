import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMaintenanceWindowsForTargetResult: Hashable, Sendable, JSON.Coded {
        @Named("WindowIdentities")
        public var windowIdentities: [Amazon.SSM.MaintenanceWindowIdentityForTarget]?
        @Named("NextToken")
        public var nextToken: String?

        public init(windowIdentities: [Amazon.SSM.MaintenanceWindowIdentityForTarget]? = nil, nextToken: String? = nil) {
            self.windowIdentities = windowIdentities
            self.nextToken = nextToken
        }
    }
}
