import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowExecutionTaskIdentity: Hashable, Sendable, JSON.Coded {
        @Named("WindowExecutionId")
        public var windowExecutionId: String?
        @Named("TaskExecutionId")
        public var taskExecutionId: String?
        @Named("Status")
        public var status: Amazon.SSM.MaintenanceWindowExecutionTaskIdentity.Status?
        @Named("StatusDetails")
        public var statusDetails: String?
        @Named("StartTime")
        public var startTime: Double?
        @Named("EndTime")
        public var endTime: Double?
        @Named("TaskArn")
        public var taskArn: String?
        @Named("TaskType")
        public var taskType: Amazon.SSM.MaintenanceWindowExecutionTaskIdentity.TaskType?
        @Named("AlarmConfiguration")
        public var alarmConfiguration: Amazon.SSM.AlarmConfiguration?
        @Named("TriggeredAlarms")
        public var triggeredAlarms: [Amazon.SSM.AlarmStateInformation]?

        public init(
            windowExecutionId: String? = nil,
            taskExecutionId: String? = nil,
            status: Amazon.SSM.MaintenanceWindowExecutionTaskIdentity.Status? = nil,
            statusDetails: String? = nil,
            startTime: Double? = nil,
            endTime: Double? = nil,
            taskArn: String? = nil,
            taskType: Amazon.SSM.MaintenanceWindowExecutionTaskIdentity.TaskType? = nil,
            alarmConfiguration: Amazon.SSM.AlarmConfiguration? = nil,
            triggeredAlarms: [Amazon.SSM.AlarmStateInformation]? = nil
        ) {
            self.windowExecutionId = windowExecutionId
            self.taskExecutionId = taskExecutionId
            self.status = status
            self.statusDetails = statusDetails
            self.startTime = startTime
            self.endTime = endTime
            self.taskArn = taskArn
            self.taskType = taskType
            self.alarmConfiguration = alarmConfiguration
            self.triggeredAlarms = triggeredAlarms
        }
    }
}

extension Amazon.SSM.MaintenanceWindowExecutionTaskIdentity.Status {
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

extension Amazon.SSM.MaintenanceWindowExecutionTaskIdentity.TaskType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RUN_COMMAND": .runCommand
            case "AUTOMATION": .automation
            case "STEP_FUNCTIONS": .stepFunctions
            case "LAMBDA": .lambda
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .runCommand: "RUN_COMMAND"
        case .automation: "AUTOMATION"
        case .stepFunctions: "STEP_FUNCTIONS"
        case .lambda: "LAMBDA"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.MaintenanceWindowExecutionTaskIdentity {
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

extension Amazon.SSM.MaintenanceWindowExecutionTaskIdentity {
    public enum TaskType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runCommand
        case automation
        case stepFunctions
        case lambda
        case other(String)
    }
}
