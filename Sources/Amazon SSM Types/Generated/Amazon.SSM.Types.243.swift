import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolvedTargets: Hashable, Sendable, JSON.Coded {
        @Named("ParameterValues")
        public var parameterValues: [String]?
        @Named("Truncated")
        public var truncated: Bool?

        public init(parameterValues: [String]? = nil, truncated: Bool? = nil) {
            self.parameterValues = parameterValues
            self.truncated = truncated
        }
    }
}
