import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateCloudConnectorResult: Hashable, Sendable, JSON.Coded {
        @Named("ValidationFindings")
        public var validationFindings: [Amazon.SSM.ValidationFinding]?
        @Named("NextToken")
        public var nextToken: String?

        public init(validationFindings: [Amazon.SSM.ValidationFinding]? = nil, nextToken: String? = nil) {
            self.validationFindings = validationFindings
            self.nextToken = nextToken
        }
    }
}
