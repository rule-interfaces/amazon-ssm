import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetParametersByPathResult: Hashable, Sendable, JSON.Coded {
        @Named("Parameters")
        public var parameters: [Amazon.SSM.Parameter]?
        @Named("NextToken")
        public var nextToken: String?

        public init(parameters: [Amazon.SSM.Parameter]? = nil, nextToken: String? = nil) {
            self.parameters = parameters
            self.nextToken = nextToken
        }
    }
}
