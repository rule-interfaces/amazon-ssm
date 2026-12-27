import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowRunCommandParameters: Hashable, Sendable, JSON.Coded {
        @Named("Comment")
        public var comment: String?
        @Named("CloudWatchOutputConfig")
        public var cloudWatchOutputConfig: Amazon.SSM.CloudWatchOutputConfig?
        @Named("DocumentHash")
        public var documentHash: String?
        @Named("DocumentHashType")
        public var documentHashType: Amazon.SSM.MaintenanceWindowRunCommandParameters.DocumentHashType?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("NotificationConfig")
        public var notificationConfig: Amazon.SSM.NotificationConfig?
        @Named("OutputS3BucketName")
        public var outputS3BucketName: String?
        @Named("OutputS3KeyPrefix")
        public var outputS3KeyPrefix: String?
        @Named("Parameters")
        public var parameters: [String: [String]]?
        @Named("ServiceRoleArn")
        public var serviceRoleArn: String?
        @Named("TimeoutSeconds")
        public var timeoutSeconds: Int32?

        public init(
            comment: String? = nil,
            cloudWatchOutputConfig: Amazon.SSM.CloudWatchOutputConfig? = nil,
            documentHash: String? = nil,
            documentHashType: Amazon.SSM.MaintenanceWindowRunCommandParameters.DocumentHashType? = nil,
            documentVersion: String? = nil,
            notificationConfig: Amazon.SSM.NotificationConfig? = nil,
            outputS3BucketName: String? = nil,
            outputS3KeyPrefix: String? = nil,
            parameters: [String: [String]]? = nil,
            serviceRoleArn: String? = nil,
            timeoutSeconds: Int32? = nil
        ) {
            self.comment = comment
            self.cloudWatchOutputConfig = cloudWatchOutputConfig
            self.documentHash = documentHash
            self.documentHashType = documentHashType
            self.documentVersion = documentVersion
            self.notificationConfig = notificationConfig
            self.outputS3BucketName = outputS3BucketName
            self.outputS3KeyPrefix = outputS3KeyPrefix
            self.parameters = parameters
            self.serviceRoleArn = serviceRoleArn
            self.timeoutSeconds = timeoutSeconds
        }
    }
}

extension Amazon.SSM.MaintenanceWindowRunCommandParameters.DocumentHashType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Sha256": .sha256
            case "Sha1": .sha1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sha256: "Sha256"
        case .sha1: "Sha1"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.MaintenanceWindowRunCommandParameters {
    public enum DocumentHashType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sha256
        case sha1
        case other(String)
    }
}

extension Amazon.SSM.MaintenanceWindowRunCommandParameters: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "comment": comment as Any,
                "cloudWatchOutputConfig": cloudWatchOutputConfig as Any,
                "documentHash": documentHash as Any,
                "documentHashType": documentHashType as Any,
                "documentVersion": documentVersion as Any,
                "notificationConfig": notificationConfig as Any,
                "outputS3BucketName": outputS3BucketName as Any,
                "outputS3KeyPrefix": outputS3KeyPrefix as Any,
                "parameters": parameters.map { _ in "hidden" } as Any,
                "serviceRoleArn": serviceRoleArn as Any,
                "timeoutSeconds": timeoutSeconds as Any,
            ],
            displayStyle: .struct
        )
    }
}
