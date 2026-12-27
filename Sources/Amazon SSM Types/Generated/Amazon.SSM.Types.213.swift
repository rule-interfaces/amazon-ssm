import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommandInvocation: Hashable, Sendable, JSON.Coded {
        @Named("CommandId")
        public var commandId: String?
        @Named("InstanceId")
        public var instanceId: String?
        @Named("InstanceName")
        public var instanceName: String?
        @Named("Comment")
        public var comment: String?
        @Named("DocumentName")
        public var documentName: String?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("RequestedDateTime")
        public var requestedDateTime: Double?
        @Named("Status")
        public var status: Amazon.SSM.CommandInvocation.Status?
        @Named("StatusDetails")
        public var statusDetails: String?
        @Named("TraceOutput")
        public var traceOutput: String?
        @Named("StandardOutputUrl")
        public var standardOutputUrl: String?
        @Named("StandardErrorUrl")
        public var standardErrorUrl: String?
        @Named("CommandPlugins")
        public var commandPlugins: [Amazon.SSM.CommandPlugin]?
        @Named("ServiceRole")
        public var serviceRole: String?
        @Named("NotificationConfig")
        public var notificationConfig: Amazon.SSM.NotificationConfig?
        @Named("CloudWatchOutputConfig")
        public var cloudWatchOutputConfig: Amazon.SSM.CloudWatchOutputConfig?

        public init(
            commandId: String? = nil,
            instanceId: String? = nil,
            instanceName: String? = nil,
            comment: String? = nil,
            documentName: String? = nil,
            documentVersion: String? = nil,
            requestedDateTime: Double? = nil,
            status: Amazon.SSM.CommandInvocation.Status? = nil,
            statusDetails: String? = nil,
            traceOutput: String? = nil,
            standardOutputUrl: String? = nil,
            standardErrorUrl: String? = nil,
            commandPlugins: [Amazon.SSM.CommandPlugin]? = nil,
            serviceRole: String? = nil,
            notificationConfig: Amazon.SSM.NotificationConfig? = nil,
            cloudWatchOutputConfig: Amazon.SSM.CloudWatchOutputConfig? = nil
        ) {
            self.commandId = commandId
            self.instanceId = instanceId
            self.instanceName = instanceName
            self.comment = comment
            self.documentName = documentName
            self.documentVersion = documentVersion
            self.requestedDateTime = requestedDateTime
            self.status = status
            self.statusDetails = statusDetails
            self.traceOutput = traceOutput
            self.standardOutputUrl = standardOutputUrl
            self.standardErrorUrl = standardErrorUrl
            self.commandPlugins = commandPlugins
            self.serviceRole = serviceRole
            self.notificationConfig = notificationConfig
            self.cloudWatchOutputConfig = cloudWatchOutputConfig
        }
    }
}

extension Amazon.SSM.CommandInvocation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "InProgress": .inProgress
            case "Delayed": .delayed
            case "Success": .success
            case "Cancelled": .cancelled
            case "TimedOut": .timedOut
            case "Failed": .failed
            case "Cancelling": .cancelling
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .inProgress: "InProgress"
        case .delayed: "Delayed"
        case .success: "Success"
        case .cancelled: "Cancelled"
        case .timedOut: "TimedOut"
        case .failed: "Failed"
        case .cancelling: "Cancelling"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.CommandInvocation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case delayed
        case success
        case cancelled
        case timedOut
        case failed
        case cancelling
        case other(String)
    }
}
