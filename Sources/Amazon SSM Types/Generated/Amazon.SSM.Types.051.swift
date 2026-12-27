import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMaintenanceWindowScheduleResult: Hashable, Sendable, JSON.Coded {
        @Named("ScheduledWindowExecutions")
        public var scheduledWindowExecutions: [Amazon.SSM.ScheduledWindowExecution]?
        @Named("NextToken")
        public var nextToken: String?

        public init(scheduledWindowExecutions: [Amazon.SSM.ScheduledWindowExecution]? = nil, nextToken: String? = nil) {
            self.scheduledWindowExecutions = scheduledWindowExecutions
            self.nextToken = nextToken
        }
    }
}
