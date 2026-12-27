import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsMetadataFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String
        @Named("Values")
        public var values: [String]

        public init(key: String, values: [String]) {
            self.key = key
            self.values = values
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOpsMetadataResult: Hashable, Sendable, JSON.Coded {
        @Named("OpsMetadataList")
        public var opsMetadataList: [Amazon.SSM.OpsMetadata]?
        @Named("NextToken")
        public var nextToken: String?

        public init(opsMetadataList: [Amazon.SSM.OpsMetadata]? = nil, nextToken: String? = nil) {
            self.opsMetadataList = opsMetadataList
            self.nextToken = nextToken
        }
    }
}
