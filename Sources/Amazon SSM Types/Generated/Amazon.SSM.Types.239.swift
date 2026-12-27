import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReviewInformation: Hashable, Sendable, JSON.Coded {
        @Named("ReviewedTime")
        public var reviewedTime: Double?
        @Named("Status")
        public var status: Amazon.SSM.ReviewInformation.Status?
        @Named("Reviewer")
        public var reviewer: String?

        public init(reviewedTime: Double? = nil, status: Amazon.SSM.ReviewInformation.Status? = nil, reviewer: String? = nil) {
            self.reviewedTime = reviewedTime
            self.status = status
            self.reviewer = reviewer
        }
    }
}

extension Amazon.SSM.ReviewInformation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "NOT_REVIEWED": .notReviewed
            case "PENDING": .pending
            case "REJECTED": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .notReviewed: "NOT_REVIEWED"
        case .pending: "PENDING"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.ReviewInformation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case notReviewed
        case pending
        case rejected
        case other(String)
    }
}
