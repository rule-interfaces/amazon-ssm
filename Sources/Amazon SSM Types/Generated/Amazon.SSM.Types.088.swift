import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetParameterResult: Hashable, Sendable, JSON.Coded {
        @Named("Parameter")
        public var parameter: Amazon.SSM.Parameter?

        public init(parameter: Amazon.SSM.Parameter? = nil) {
            self.parameter = parameter
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetParameterHistoryResult: Hashable, Sendable, JSON.Coded {
        @Named("Parameters")
        public var parameters: [Amazon.SSM.ParameterHistory]?
        @Named("NextToken")
        public var nextToken: String?

        public init(parameters: [Amazon.SSM.ParameterHistory]? = nil, nextToken: String? = nil) {
            self.parameters = parameters
            self.nextToken = nextToken
        }
    }
}
