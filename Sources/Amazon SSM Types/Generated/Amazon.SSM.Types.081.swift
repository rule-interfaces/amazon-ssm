import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMaintenanceWindowExecutionTaskResult: Hashable, Sendable, JSON.Coded {
        @Named("WindowExecutionId")
        public var windowExecutionId: String?
        @Named("TaskExecutionId")
        public var taskExecutionId: String?
        @Named("TaskArn")
        public var taskArn: String?
        @Named("ServiceRole")
        public var serviceRole: String?
        @Named("Type")
        public var type: Amazon.SSM.GetMaintenanceWindowExecutionTaskResult.TypeValue?
        @Named("TaskParameters")
        public var taskParameters: [[String: Amazon.SSM.MaintenanceWindowTaskParameterValueExpression]]?
        @Named("Priority")
        public var priority: Int32?
        @Named("MaxConcurrency")
        public var maxConcurrency: String?
        @Named("MaxErrors")
        public var maxErrors: String?
        @Named("Status")
        public var status: Amazon.SSM.GetMaintenanceWindowExecutionTaskResult.Status?
        @Named("StatusDetails")
        public var statusDetails: String?
        @Named("StartTime")
        public var startTime: Double?
        @Named("EndTime")
        public var endTime: Double?
        @Named("AlarmConfiguration")
        public var alarmConfiguration: Amazon.SSM.AlarmConfiguration?
        @Named("TriggeredAlarms")
        public var triggeredAlarms: [Amazon.SSM.AlarmStateInformation]?

        public init(
            windowExecutionId: String? = nil,
            taskExecutionId: String? = nil,
            taskArn: String? = nil,
            serviceRole: String? = nil,
            type: Amazon.SSM.GetMaintenanceWindowExecutionTaskResult.TypeValue? = nil,
            taskParameters: [[String: Amazon.SSM.MaintenanceWindowTaskParameterValueExpression]]? = nil,
            priority: Int32? = nil,
            maxConcurrency: String? = nil,
            maxErrors: String? = nil,
            status: Amazon.SSM.GetMaintenanceWindowExecutionTaskResult.Status? = nil,
            statusDetails: String? = nil,
            startTime: Double? = nil,
            endTime: Double? = nil,
            alarmConfiguration: Amazon.SSM.AlarmConfiguration? = nil,
            triggeredAlarms: [Amazon.SSM.AlarmStateInformation]? = nil
        ) {
            self.windowExecutionId = windowExecutionId
            self.taskExecutionId = taskExecutionId
            self.taskArn = taskArn
            self.serviceRole = serviceRole
            self.type = type
            self.taskParameters = taskParameters
            self.priority = priority
            self.maxConcurrency = maxConcurrency
            self.maxErrors = maxErrors
            self.status = status
            self.statusDetails = statusDetails
            self.startTime = startTime
            self.endTime = endTime
            self.alarmConfiguration = alarmConfiguration
            self.triggeredAlarms = triggeredAlarms
        }
    }
}

extension Amazon.SSM.GetMaintenanceWindowExecutionTaskResult.TypeValue {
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

extension Amazon.SSM.GetMaintenanceWindowExecutionTaskResult.Status {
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

extension Amazon.SSM.GetMaintenanceWindowExecutionTaskResult {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runCommand
        case automation
        case stepFunctions
        case lambda
        case other(String)
    }
}

extension Amazon.SSM.GetMaintenanceWindowExecutionTaskResult {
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

extension Amazon.SSM.GetMaintenanceWindowExecutionTaskResult: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "windowExecutionId": windowExecutionId as Any,
                "taskExecutionId": taskExecutionId as Any,
                "taskArn": taskArn as Any,
                "serviceRole": serviceRole as Any,
                "type": type as Any,
                "taskParameters": taskParameters.map { _ in "hidden" } as Any,
                "priority": priority as Any,
                "maxConcurrency": maxConcurrency as Any,
                "maxErrors": maxErrors as Any,
                "status": status as Any,
                "statusDetails": statusDetails as Any,
                "startTime": startTime as Any,
                "endTime": endTime as Any,
                "alarmConfiguration": alarmConfiguration as Any,
                "triggeredAlarms": triggeredAlarms as Any,
            ],
            displayStyle: .struct
        )
    }
}
