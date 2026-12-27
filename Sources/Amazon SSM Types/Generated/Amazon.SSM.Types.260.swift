import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentReviewerResponseSource: Hashable, Sendable, JSON.Coded {
        @Named("CreateTime")
        public var createTime: Double?
        @Named("UpdatedTime")
        public var updatedTime: Double?
        @Named("ReviewStatus")
        public var reviewStatus: Amazon.SSM.DocumentReviewerResponseSource.ReviewStatus?
        @Named("Comment")
        public var comment: [Amazon.SSM.DocumentReviewCommentSource]?
        @Named("Reviewer")
        public var reviewer: String?

        public init(
            createTime: Double? = nil,
            updatedTime: Double? = nil,
            reviewStatus: Amazon.SSM.DocumentReviewerResponseSource.ReviewStatus? = nil,
            comment: [Amazon.SSM.DocumentReviewCommentSource]? = nil,
            reviewer: String? = nil
        ) {
            self.createTime = createTime
            self.updatedTime = updatedTime
            self.reviewStatus = reviewStatus
            self.comment = comment
            self.reviewer = reviewer
        }
    }
}

extension Amazon.SSM.DocumentReviewerResponseSource.ReviewStatus {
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

extension Amazon.SSM.DocumentReviewerResponseSource {
    public enum ReviewStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case notReviewed
        case pending
        case rejected
        case other(String)
    }
}
