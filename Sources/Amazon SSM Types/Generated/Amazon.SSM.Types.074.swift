import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetExecutionPreviewResponse: Hashable, Sendable, JSON.Coded {
        @Named("ExecutionPreviewId")
        public var executionPreviewId: String?
        @Named("EndedAt")
        public var endedAt: Double?
        @Named("Status")
        public var status: Amazon.SSM.GetExecutionPreviewResponse.Status?
        @Named("StatusMessage")
        public var statusMessage: String?
        @Named("ExecutionPreview")
        public var executionPreview: Amazon.SSM.ExecutionPreview?

        public init(
            executionPreviewId: String? = nil,
            endedAt: Double? = nil,
            status: Amazon.SSM.GetExecutionPreviewResponse.Status? = nil,
            statusMessage: String? = nil,
            executionPreview: Amazon.SSM.ExecutionPreview? = nil
        ) {
            self.executionPreviewId = executionPreviewId
            self.endedAt = endedAt
            self.status = status
            self.statusMessage = statusMessage
            self.executionPreview = executionPreview
        }
    }
}

extension Amazon.SSM.GetExecutionPreviewResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "InProgress": .inProgress
            case "Success": .success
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
        case .failed: "Failed"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.GetExecutionPreviewResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case success
        case failed
        case other(String)
    }
}
