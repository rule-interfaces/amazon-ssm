import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetPreview: Hashable, Sendable, JSON.Coded {
        @Named("Count")
        public var count: Int32?
        @Named("TargetType")
        public var targetType: String?

        public init(count: Int32? = nil, targetType: String? = nil) {
            self.count = count
            self.targetType = targetType
        }
    }
}
