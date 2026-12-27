import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCloudConnectorsResult: Hashable, Sendable, JSON.Coded {
        @Named("CloudConnectors")
        public var cloudConnectors: [Amazon.SSM.CloudConnectorSummary]?
        @Named("NextToken")
        public var nextToken: String?

        public init(cloudConnectors: [Amazon.SSM.CloudConnectorSummary]? = nil, nextToken: String? = nil) {
            self.cloudConnectors = cloudConnectors
            self.nextToken = nextToken
        }
    }
}
