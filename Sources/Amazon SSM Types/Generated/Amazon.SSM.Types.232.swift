import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentReviewCommentSource: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: String?
        @Named("Content")
        public var content: String?

        public init(type: String? = nil, content: String? = nil) {
            self.type = type
            self.content = content
        }
    }
}
