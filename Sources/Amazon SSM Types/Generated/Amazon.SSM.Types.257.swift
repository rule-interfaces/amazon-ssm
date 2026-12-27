import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommandPlugin: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Status")
        public var status: Amazon.SSM.CommandPlugin.Status?
        @Named("StatusDetails")
        public var statusDetails: String?
        @Named("ResponseCode")
        public var responseCode: Int32?
        @Named("ResponseStartDateTime")
        public var responseStartDateTime: Double?
        @Named("ResponseFinishDateTime")
        public var responseFinishDateTime: Double?
        @Named("Output")
        public var output: String?
        @Named("StandardOutputUrl")
        public var standardOutputUrl: String?
        @Named("StandardErrorUrl")
        public var standardErrorUrl: String?
        @Named("OutputS3Region")
        public var outputS3Region: String?
        @Named("OutputS3BucketName")
        public var outputS3BucketName: String?
        @Named("OutputS3KeyPrefix")
        public var outputS3KeyPrefix: String?

        public init(
            name: String? = nil,
            status: Amazon.SSM.CommandPlugin.Status? = nil,
            statusDetails: String? = nil,
            responseCode: Int32? = nil,
            responseStartDateTime: Double? = nil,
            responseFinishDateTime: Double? = nil,
            output: String? = nil,
            standardOutputUrl: String? = nil,
            standardErrorUrl: String? = nil,
            outputS3Region: String? = nil,
            outputS3BucketName: String? = nil,
            outputS3KeyPrefix: String? = nil
        ) {
            self.name = name
            self.status = status
            self.statusDetails = statusDetails
            self.responseCode = responseCode
            self.responseStartDateTime = responseStartDateTime
            self.responseFinishDateTime = responseFinishDateTime
            self.output = output
            self.standardOutputUrl = standardOutputUrl
            self.standardErrorUrl = standardErrorUrl
            self.outputS3Region = outputS3Region
            self.outputS3BucketName = outputS3BucketName
            self.outputS3KeyPrefix = outputS3KeyPrefix
        }
    }
}

extension Amazon.SSM.CommandPlugin.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "InProgress": .inProgress
            case "Success": .success
            case "TimedOut": .timedOut
            case "Cancelled": .cancelled
            case "Failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .inProgress: "InProgress"
        case .success: "Success"
        case .timedOut: "TimedOut"
        case .cancelled: "Cancelled"
        case .failed: "Failed"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.CommandPlugin {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case success
        case timedOut
        case cancelled
        case failed
        case other(String)
    }
}
