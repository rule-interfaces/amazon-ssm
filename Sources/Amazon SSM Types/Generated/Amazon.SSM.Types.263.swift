import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsItemIdentity: Hashable, Sendable, JSON.Coded {
        @Named("Arn")
        public var arn: String?

        public init(arn: String? = nil) {
            self.arn = arn
        }
    }
}
