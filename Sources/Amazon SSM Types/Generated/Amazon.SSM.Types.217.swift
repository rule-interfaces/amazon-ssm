import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentMetadataResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("ReviewerResponse")
        public var reviewerResponse: [Amazon.SSM.DocumentReviewerResponseSource]?

        public init(reviewerResponse: [Amazon.SSM.DocumentReviewerResponseSource]? = nil) {
            self.reviewerResponse = reviewerResponse
        }
    }
}
