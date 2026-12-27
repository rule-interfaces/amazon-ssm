import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOpsItemResponse: Hashable, Sendable, JSON.Coded {
        @Named("OpsItem")
        public var opsItem: Amazon.SSM.OpsItem?

        public init(opsItem: Amazon.SSM.OpsItem? = nil) {
            self.opsItem = opsItem
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOpsMetadataResult: Hashable, Sendable, JSON.Coded {
        @Named("ResourceId")
        public var resourceId: String?
        @Named("Metadata")
        public var metadata: [String: Amazon.SSM.MetadataValue]?
        @Named("NextToken")
        public var nextToken: String?

        public init(resourceId: String? = nil, metadata: [String: Amazon.SSM.MetadataValue]? = nil, nextToken: String? = nil) {
            self.resourceId = resourceId
            self.metadata = metadata
            self.nextToken = nextToken
        }
    }
}
