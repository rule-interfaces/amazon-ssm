import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentReviews: Hashable, Sendable, JSON.Coded {
        @Named("Action")
        public var action: Amazon.SSM.DocumentReviews.Action
        @Named("Comment")
        public var comment: [Amazon.SSM.DocumentReviewCommentSource]?

        public init(action: Amazon.SSM.DocumentReviews.Action, comment: [Amazon.SSM.DocumentReviewCommentSource]? = nil) {
            self.action = action
            self.comment = comment
        }
    }
}

extension Amazon.SSM.DocumentReviews.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SendForReview": .sendForReview
            case "UpdateReview": .updateReview
            case "Approve": .approve
            case "Reject": .reject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sendForReview: "SendForReview"
        case .updateReview: "UpdateReview"
        case .approve: "Approve"
        case .reject: "Reject"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.DocumentReviews {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sendForReview
        case updateReview
        case approve
        case reject
        case other(String)
    }
}
