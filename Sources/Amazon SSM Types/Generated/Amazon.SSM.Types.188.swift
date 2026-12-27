import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowTask: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String?
        @Named("WindowTaskId")
        public var windowTaskId: String?
        @Named("TaskArn")
        public var taskArn: String?
        @Named("Type")
        public var type: Amazon.SSM.MaintenanceWindowTask.TypeValue?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("TaskParameters")
        public var taskParameters: [String: Amazon.SSM.MaintenanceWindowTaskParameterValueExpression]?
        @Named("Priority")
        public var priority: Int32?
        @Named("LoggingInfo")
        public var loggingInfo: Amazon.SSM.LoggingInfo?
        @Named("ServiceRoleArn")
        public var serviceRoleArn: String?
        @Named("MaxConcurrency")
        public var maxConcurrency: String?
        @Named("MaxErrors")
        public var maxErrors: String?
        @Named("Name")
        public var name: String?
        @Named("Description")
        public var description: String?
        @Named("CutoffBehavior")
        public var cutoffBehavior: Amazon.SSM.MaintenanceWindowTask.CutoffBehavior?
        @Named("AlarmConfiguration")
        public var alarmConfiguration: Amazon.SSM.AlarmConfiguration?

        public init(
            windowId: String? = nil,
            windowTaskId: String? = nil,
            taskArn: String? = nil,
            type: Amazon.SSM.MaintenanceWindowTask.TypeValue? = nil,
            targets: [Amazon.SSM.Target]? = nil,
            taskParameters: [String: Amazon.SSM.MaintenanceWindowTaskParameterValueExpression]? = nil,
            priority: Int32? = nil,
            loggingInfo: Amazon.SSM.LoggingInfo? = nil,
            serviceRoleArn: String? = nil,
            maxConcurrency: String? = nil,
            maxErrors: String? = nil,
            name: String? = nil,
            description: String? = nil,
            cutoffBehavior: Amazon.SSM.MaintenanceWindowTask.CutoffBehavior? = nil,
            alarmConfiguration: Amazon.SSM.AlarmConfiguration? = nil
        ) {
            self.windowId = windowId
            self.windowTaskId = windowTaskId
            self.taskArn = taskArn
            self.type = type
            self.targets = targets
            self.taskParameters = taskParameters
            self.priority = priority
            self.loggingInfo = loggingInfo
            self.serviceRoleArn = serviceRoleArn
            self.maxConcurrency = maxConcurrency
            self.maxErrors = maxErrors
            self.name = name
            self.description = description
            self.cutoffBehavior = cutoffBehavior
            self.alarmConfiguration = alarmConfiguration
        }
    }
}

extension Amazon.SSM.MaintenanceWindowTask.TypeValue {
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

extension Amazon.SSM.MaintenanceWindowTask.CutoffBehavior {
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

extension Amazon.SSM.MaintenanceWindowTask {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runCommand
        case automation
        case stepFunctions
        case lambda
        case other(String)
    }
}

extension Amazon.SSM.MaintenanceWindowTask {
    public enum CutoffBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case continueTask
        case cancelTask
        case other(String)
    }
}

extension Amazon.SSM.MaintenanceWindowTask: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "windowId": windowId as Any,
                "windowTaskId": windowTaskId as Any,
                "taskArn": taskArn as Any,
                "type": type as Any,
                "targets": targets as Any,
                "taskParameters": taskParameters.map { _ in "hidden" } as Any,
                "priority": priority as Any,
                "loggingInfo": loggingInfo as Any,
                "serviceRoleArn": serviceRoleArn as Any,
                "maxConcurrency": maxConcurrency as Any,
                "maxErrors": maxErrors as Any,
                "name": name as Any,
                "description": description.map { _ in "hidden" } as Any,
                "cutoffBehavior": cutoffBehavior as Any,
                "alarmConfiguration": alarmConfiguration as Any,
            ],
            displayStyle: .struct
        )
    }
}
