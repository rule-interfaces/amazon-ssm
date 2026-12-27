import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMaintenanceWindowTargetsResult: Hashable, Sendable, JSON.Coded {
        @Named("Targets")
        public var targets: [Amazon.SSM.MaintenanceWindowTarget]?
        @Named("NextToken")
        public var nextToken: String?

        public init(targets: [Amazon.SSM.MaintenanceWindowTarget]? = nil, nextToken: String? = nil) {
            self.targets = targets
            self.nextToken = nextToken
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMaintenanceWindowTasksResult: Hashable, Sendable, JSON.Coded {
        @Named("Tasks")
        public var tasks: [Amazon.SSM.MaintenanceWindowTask]?
        @Named("NextToken")
        public var nextToken: String?

        public init(tasks: [Amazon.SSM.MaintenanceWindowTask]? = nil, nextToken: String? = nil) {
            self.tasks = tasks
            self.nextToken = nextToken
        }
    }
}
