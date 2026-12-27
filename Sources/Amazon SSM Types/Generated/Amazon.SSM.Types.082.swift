import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMaintenanceWindowExecutionTaskInvocationResult: Hashable, Sendable, JSON.Coded {
        @Named("WindowExecutionId")
        public var windowExecutionId: String?
        @Named("TaskExecutionId")
        public var taskExecutionId: String?
        @Named("InvocationId")
        public var invocationId: String?
        @Named("ExecutionId")
        public var executionId: String?
        @Named("TaskType")
        public var taskType: Amazon.SSM.GetMaintenanceWindowExecutionTaskInvocationResult.TaskType?
        @Named("Parameters")
        public var parameters: String?
        @Named("Status")
        public var status: Amazon.SSM.GetMaintenanceWindowExecutionTaskInvocationResult.Status?
        @Named("StatusDetails")
        public var statusDetails: String?
        @Named("StartTime")
        public var startTime: Double?
        @Named("EndTime")
        public var endTime: Double?
        @Named("OwnerInformation")
        public var ownerInformation: String?
        @Named("WindowTargetId")
        public var windowTargetId: String?

        public init(
            windowExecutionId: String? = nil,
            taskExecutionId: String? = nil,
            invocationId: String? = nil,
            executionId: String? = nil,
            taskType: Amazon.SSM.GetMaintenanceWindowExecutionTaskInvocationResult.TaskType? = nil,
            parameters: String? = nil,
            status: Amazon.SSM.GetMaintenanceWindowExecutionTaskInvocationResult.Status? = nil,
            statusDetails: String? = nil,
            startTime: Double? = nil,
            endTime: Double? = nil,
            ownerInformation: String? = nil,
            windowTargetId: String? = nil
        ) {
            self.windowExecutionId = windowExecutionId
            self.taskExecutionId = taskExecutionId
            self.invocationId = invocationId
            self.executionId = executionId
            self.taskType = taskType
            self.parameters = parameters
            self.status = status
            self.statusDetails = statusDetails
            self.startTime = startTime
            self.endTime = endTime
            self.ownerInformation = ownerInformation
            self.windowTargetId = windowTargetId
        }
    }
}

extension Amazon.SSM.GetMaintenanceWindowExecutionTaskInvocationResult.TaskType {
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

extension Amazon.SSM.GetMaintenanceWindowExecutionTaskInvocationResult.Status {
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

extension Amazon.SSM.GetMaintenanceWindowExecutionTaskInvocationResult {
    public enum TaskType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runCommand
        case automation
        case stepFunctions
        case lambda
        case other(String)
    }
}

extension Amazon.SSM.GetMaintenanceWindowExecutionTaskInvocationResult {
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

extension Amazon.SSM.GetMaintenanceWindowExecutionTaskInvocationResult: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "windowExecutionId": windowExecutionId as Any,
                "taskExecutionId": taskExecutionId as Any,
                "invocationId": invocationId as Any,
                "executionId": executionId as Any,
                "taskType": taskType as Any,
                "parameters": parameters.map { _ in "hidden" } as Any,
                "status": status as Any,
                "statusDetails": statusDetails as Any,
                "startTime": startTime as Any,
                "endTime": endTime as Any,
                "ownerInformation": ownerInformation.map { _ in "hidden" } as Any,
                "windowTargetId": windowTargetId as Any,
            ],
            displayStyle: .struct
        )
    }
}
