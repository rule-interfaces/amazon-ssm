import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputSource: Hashable, Sendable, JSON.Coded {
        @Named("OutputSourceId")
        public var outputSourceId: String?
        @Named("OutputSourceType")
        public var outputSourceType: String?

        public init(outputSourceId: String? = nil, outputSourceType: String? = nil) {
            self.outputSourceId = outputSourceId
            self.outputSourceType = outputSourceType
        }
    }
}
