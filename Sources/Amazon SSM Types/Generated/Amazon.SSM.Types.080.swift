import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMaintenanceWindowExecutionResult: Hashable, Sendable, JSON.Coded {
        @Named("WindowExecutionId")
        public var windowExecutionId: String?
        @Named("TaskIds")
        public var taskIds: [String]?
        @Named("Status")
        public var status: Amazon.SSM.GetMaintenanceWindowExecutionResult.Status?
        @Named("StatusDetails")
        public var statusDetails: String?
        @Named("StartTime")
        public var startTime: Double?
        @Named("EndTime")
        public var endTime: Double?

        public init(
            windowExecutionId: String? = nil,
            taskIds: [String]? = nil,
            status: Amazon.SSM.GetMaintenanceWindowExecutionResult.Status? = nil,
            statusDetails: String? = nil,
            startTime: Double? = nil,
            endTime: Double? = nil
        ) {
            self.windowExecutionId = windowExecutionId
            self.taskIds = taskIds
            self.status = status
            self.statusDetails = statusDetails
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}

extension Amazon.SSM.GetMaintenanceWindowExecutionResult.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "IN_PROGRESS": .inProgress
            case "SUCCESS": .success
            case "FAILED": .failed
            case "TIMED_OUT": .timedOut
            case "CANCELLING": .cancelling
            case "CANCELLED": .cancelled
            case "SKIPPED_OVERLAPPING": .skippedOverlapping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .inProgress: "IN_PROGRESS"
        case .success: "SUCCESS"
        case .failed: "FAILED"
        case .timedOut: "TIMED_OUT"
        case .cancelling: "CANCELLING"
        case .cancelled: "CANCELLED"
        case .skippedOverlapping: "SKIPPED_OVERLAPPING"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.GetMaintenanceWindowExecutionResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case success
        case failed
        case timedOut
        case cancelling
        case cancelled
        case skippedOverlapping
        case other(String)
    }
}
