import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCommandInvocationResult: Hashable, Sendable, JSON.Coded {
        @Named("CommandId")
        public var commandId: String?
        @Named("InstanceId")
        public var instanceId: String?
        @Named("Comment")
        public var comment: String?
        @Named("DocumentName")
        public var documentName: String?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("PluginName")
        public var pluginName: String?
        @Named("ResponseCode")
        public var responseCode: Int32?
        @Named("ExecutionStartDateTime")
        public var executionStartDateTime: String?
        @Named("ExecutionElapsedTime")
        public var executionElapsedTime: String?
        @Named("ExecutionEndDateTime")
        public var executionEndDateTime: String?
        @Named("Status")
        public var status: Amazon.SSM.GetCommandInvocationResult.Status?
        @Named("StatusDetails")
        public var statusDetails: String?
        @Named("StandardOutputContent")
        public var standardOutputContent: String?
        @Named("StandardOutputUrl")
        public var standardOutputUrl: String?
        @Named("StandardErrorContent")
        public var standardErrorContent: String?
        @Named("StandardErrorUrl")
        public var standardErrorUrl: String?
        @Named("CloudWatchOutputConfig")
        public var cloudWatchOutputConfig: Amazon.SSM.CloudWatchOutputConfig?

        public init(
            commandId: String? = nil,
            instanceId: String? = nil,
            comment: String? = nil,
            documentName: String? = nil,
            documentVersion: String? = nil,
            pluginName: String? = nil,
            responseCode: Int32? = nil,
            executionStartDateTime: String? = nil,
            executionElapsedTime: String? = nil,
            executionEndDateTime: String? = nil,
            status: Amazon.SSM.GetCommandInvocationResult.Status? = nil,
            statusDetails: String? = nil,
            standardOutputContent: String? = nil,
            standardOutputUrl: String? = nil,
            standardErrorContent: String? = nil,
            standardErrorUrl: String? = nil,
            cloudWatchOutputConfig: Amazon.SSM.CloudWatchOutputConfig? = nil
        ) {
            self.commandId = commandId
            self.instanceId = instanceId
            self.comment = comment
            self.documentName = documentName
            self.documentVersion = documentVersion
            self.pluginName = pluginName
            self.responseCode = responseCode
            self.executionStartDateTime = executionStartDateTime
            self.executionElapsedTime = executionElapsedTime
            self.executionEndDateTime = executionEndDateTime
            self.status = status
            self.statusDetails = statusDetails
            self.standardOutputContent = standardOutputContent
            self.standardOutputUrl = standardOutputUrl
            self.standardErrorContent = standardErrorContent
            self.standardErrorUrl = standardErrorUrl
            self.cloudWatchOutputConfig = cloudWatchOutputConfig
        }
    }
}

extension Amazon.SSM.GetCommandInvocationResult.Status {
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

extension Amazon.SSM.GetCommandInvocationResult {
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
