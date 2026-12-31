import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMaintenanceWindowTaskResult: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String?
        @Named("WindowTaskId")
        public var windowTaskId: String?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("TaskArn")
        public var taskArn: String?
        @Named("ServiceRoleArn")
        public var serviceRoleArn: String?
        @Named("TaskType")
        public var taskType: Amazon.SSM.GetMaintenanceWindowTaskResult.TaskType?
        @Named("TaskParameters")
        public var taskParameters: [String: Amazon.SSM.MaintenanceWindowTaskParameterValueExpression]?
        @Named("TaskInvocationParameters")
        public var taskInvocationParameters: Amazon.SSM.MaintenanceWindowTaskInvocationParameters?
        @Named("Priority")
        public var priority: Int32?
        @Named("MaxConcurrency")
        public var maxConcurrency: String?
        @Named("MaxErrors")
        public var maxErrors: String?
        @Named("LoggingInfo")
        public var loggingInfo: Amazon.SSM.LoggingInfo?
        @Named("Name")
        public var name: String?
        @Named("Description")
        public var description: String?
        @Named("CutoffBehavior")
        public var cutoffBehavior: Amazon.SSM.GetMaintenanceWindowTaskResult.CutoffBehavior?
        @Named("AlarmConfiguration")
        public var alarmConfiguration: Amazon.SSM.AlarmConfiguration?

        @inline(never)
        public init(
            windowId: String? = nil,
            windowTaskId: String? = nil,
            targets: [Amazon.SSM.Target]? = nil,
            taskArn: String? = nil,
            serviceRoleArn: String? = nil,
            taskType: Amazon.SSM.GetMaintenanceWindowTaskResult.TaskType? = nil,
            taskParameters: [String: Amazon.SSM.MaintenanceWindowTaskParameterValueExpression]? = nil,
            taskInvocationParameters: Amazon.SSM.MaintenanceWindowTaskInvocationParameters? = nil,
            priority: Int32? = nil,
            maxConcurrency: String? = nil,
            maxErrors: String? = nil,
            loggingInfo: Amazon.SSM.LoggingInfo? = nil,
            name: String? = nil,
            description: String? = nil,
            cutoffBehavior: Amazon.SSM.GetMaintenanceWindowTaskResult.CutoffBehavior? = nil,
            alarmConfiguration: Amazon.SSM.AlarmConfiguration? = nil
        ) {
            self.windowId = windowId
            self.windowTaskId = windowTaskId
            self.targets = targets
            self.taskArn = taskArn
            self.serviceRoleArn = serviceRoleArn
            self.taskType = taskType
            self.taskParameters = taskParameters
            self.taskInvocationParameters = taskInvocationParameters
            self.priority = priority
            self.maxConcurrency = maxConcurrency
            self.maxErrors = maxErrors
            self.loggingInfo = loggingInfo
            self.name = name
            self.description = description
            self.cutoffBehavior = cutoffBehavior
            self.alarmConfiguration = alarmConfiguration
        }
    }
}

extension Amazon.SSM.GetMaintenanceWindowTaskResult.TaskType {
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

extension Amazon.SSM.GetMaintenanceWindowTaskResult.CutoffBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTINUE_TASK": .continueTask
            case "CANCEL_TASK": .cancelTask
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .continueTask: "CONTINUE_TASK"
        case .cancelTask: "CANCEL_TASK"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.GetMaintenanceWindowTaskResult {
    public enum TaskType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runCommand
        case automation
        case stepFunctions
        case lambda
        case other(String)
    }
}

extension Amazon.SSM.GetMaintenanceWindowTaskResult {
    public enum CutoffBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case continueTask
        case cancelTask
        case other(String)
    }
}

extension Amazon.SSM.GetMaintenanceWindowTaskResult: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "windowId": windowId as Any,
                "windowTaskId": windowTaskId as Any,
                "targets": targets as Any,
                "taskArn": taskArn as Any,
                "serviceRoleArn": serviceRoleArn as Any,
                "taskType": taskType as Any,
                "taskParameters": taskParameters.map { _ in "hidden" } as Any,
                "taskInvocationParameters": taskInvocationParameters as Any,
                "priority": priority as Any,
                "maxConcurrency": maxConcurrency as Any,
                "maxErrors": maxErrors as Any,
                "loggingInfo": loggingInfo as Any,
                "name": name as Any,
                "description": description.map { _ in "hidden" } as Any,
                "cutoffBehavior": cutoffBehavior as Any,
                "alarmConfiguration": alarmConfiguration as Any,
            ],
            displayStyle: .struct
        )
    }
}
