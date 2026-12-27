import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3OutputUrl: Hashable, Sendable, JSON.Coded {
        @Named("OutputUrl")
        public var outputUrl: String?

        public init(outputUrl: String? = nil) {
            self.outputUrl = outputUrl
        }
    }
}
