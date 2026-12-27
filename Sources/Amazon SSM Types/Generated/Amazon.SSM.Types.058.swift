import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParameterStringFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String
        @Named("Option")
        public var option: String?
        @Named("Values")
        public var values: [String]?

        public init(key: String, option: String? = nil, values: [String]? = nil) {
            self.key = key
            self.option = option
            self.values = values
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeParametersResult: Hashable, Sendable, JSON.Coded {
        @Named("Parameters")
        public var parameters: [Amazon.SSM.ParameterMetadata]?
        @Named("NextToken")
        public var nextToken: String?

        public init(parameters: [Amazon.SSM.ParameterMetadata]? = nil, nextToken: String? = nil) {
            self.parameters = parameters
            self.nextToken = nextToken
        }
    }
}
