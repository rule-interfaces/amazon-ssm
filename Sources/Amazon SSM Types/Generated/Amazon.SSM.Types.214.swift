import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Command: Hashable, Sendable, JSON.Coded {
        @Named("CommandId")
        public var commandId: String?
        @Named("DocumentName")
        public var documentName: String?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("Comment")
        public var comment: String?
        @Named("ExpiresAfter")
        public var expiresAfter: Double?
        @Named("Parameters")
        public var parameters: [String: [String]]?
        @Named("InstanceIds")
        public var instanceIds: [String]?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("RequestedDateTime")
        public var requestedDateTime: Double?
        @Named("Status")
        public var status: Amazon.SSM.Command.Status?
        @Named("StatusDetails")
        public var statusDetails: String?
        @Named("OutputS3Region")
        public var outputS3Region: String?
        @Named("OutputS3BucketName")
        public var outputS3BucketName: String?
        @Named("OutputS3KeyPrefix")
        public var outputS3KeyPrefix: String?
        @Named("MaxConcurrency")
        public var maxConcurrency: String?
        @Named("MaxErrors")
        public var maxErrors: String?
        @Named("TargetCount")
        public var targetCount: Int32?
        @Named("CompletedCount")
        public var completedCount: Int32?
        @Named("ErrorCount")
        public var errorCount: Int32?
        @Named("DeliveryTimedOutCount")
        public var deliveryTimedOutCount: Int32?
        @Named("ServiceRole")
        public var serviceRole: String?
        @Named("NotificationConfig")
        public var notificationConfig: Amazon.SSM.NotificationConfig?
        @Named("CloudWatchOutputConfig")
        public var cloudWatchOutputConfig: Amazon.SSM.CloudWatchOutputConfig?
        @Named("TimeoutSeconds")
        public var timeoutSeconds: Int32?
        @Named("AlarmConfiguration")
        public var alarmConfiguration: Amazon.SSM.AlarmConfiguration?
        @Named("TriggeredAlarms")
        public var triggeredAlarms: [Amazon.SSM.AlarmStateInformation]?

        public init(
            commandId: String? = nil,
            documentName: String? = nil,
            documentVersion: String? = nil,
            comment: String? = nil,
            expiresAfter: Double? = nil,
            parameters: [String: [String]]? = nil,
            instanceIds: [String]? = nil,
            targets: [Amazon.SSM.Target]? = nil,
            requestedDateTime: Double? = nil,
            status: Amazon.SSM.Command.Status? = nil,
            statusDetails: String? = nil,
            outputS3Region: String? = nil,
            outputS3BucketName: String? = nil,
            outputS3KeyPrefix: String? = nil,
            maxConcurrency: String? = nil,
            maxErrors: String? = nil,
            targetCount: Int32? = nil,
            completedCount: Int32? = nil,
            errorCount: Int32? = nil,
            deliveryTimedOutCount: Int32? = nil,
            serviceRole: String? = nil,
            notificationConfig: Amazon.SSM.NotificationConfig? = nil,
            cloudWatchOutputConfig: Amazon.SSM.CloudWatchOutputConfig? = nil,
            timeoutSeconds: Int32? = nil,
            alarmConfiguration: Amazon.SSM.AlarmConfiguration? = nil,
            triggeredAlarms: [Amazon.SSM.AlarmStateInformation]? = nil
        ) {
            self.commandId = commandId
            self.documentName = documentName
            self.documentVersion = documentVersion
            self.comment = comment
            self.expiresAfter = expiresAfter
            self.parameters = parameters
            self.instanceIds = instanceIds
            self.targets = targets
            self.requestedDateTime = requestedDateTime
            self.status = status
            self.statusDetails = statusDetails
            self.outputS3Region = outputS3Region
            self.outputS3BucketName = outputS3BucketName
            self.outputS3KeyPrefix = outputS3KeyPrefix
            self.maxConcurrency = maxConcurrency
            self.maxErrors = maxErrors
            self.targetCount = targetCount
            self.completedCount = completedCount
            self.errorCount = errorCount
            self.deliveryTimedOutCount = deliveryTimedOutCount
            self.serviceRole = serviceRole
            self.notificationConfig = notificationConfig
            self.cloudWatchOutputConfig = cloudWatchOutputConfig
            self.timeoutSeconds = timeoutSeconds
            self.alarmConfiguration = alarmConfiguration
            self.triggeredAlarms = triggeredAlarms
        }
    }
}

extension Amazon.SSM.Command.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "InProgress": .inProgress
            case "Success": .success
            case "Cancelled": .cancelled
            case "Failed": .failed
            case "TimedOut": .timedOut
            case "Cancelling": .cancelling
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .inProgress: "InProgress"
        case .success: "Success"
        case .cancelled: "Cancelled"
        case .failed: "Failed"
        case .timedOut: "TimedOut"
        case .cancelling: "Cancelling"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.Command {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case success
        case cancelled
        case failed
        case timedOut
        case cancelling
        case other(String)
    }
}

extension Amazon.SSM.Command: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "commandId": commandId as Any,
                "documentName": documentName as Any,
                "documentVersion": documentVersion as Any,
                "comment": comment as Any,
                "expiresAfter": expiresAfter as Any,
                "parameters": parameters.map { _ in "hidden" } as Any,
                "instanceIds": instanceIds as Any,
                "targets": targets as Any,
                "requestedDateTime": requestedDateTime as Any,
                "status": status as Any,
                "statusDetails": statusDetails as Any,
                "outputS3Region": outputS3Region as Any,
                "outputS3BucketName": outputS3BucketName as Any,
                "outputS3KeyPrefix": outputS3KeyPrefix as Any,
                "maxConcurrency": maxConcurrency as Any,
                "maxErrors": maxErrors as Any,
                "targetCount": targetCount as Any,
                "completedCount": completedCount as Any,
                "errorCount": errorCount as Any,
                "deliveryTimedOutCount": deliveryTimedOutCount as Any,
                "serviceRole": serviceRole as Any,
                "notificationConfig": notificationConfig as Any,
                "cloudWatchOutputConfig": cloudWatchOutputConfig as Any,
                "timeoutSeconds": timeoutSeconds as Any,
                "alarmConfiguration": alarmConfiguration as Any,
                "triggeredAlarms": triggeredAlarms as Any,
            ],
            displayStyle: .struct
        )
    }
}
