import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribePatchGroupsResult: Hashable, Sendable, JSON.Coded {
        @Named("Mappings")
        public var mappings: [Amazon.SSM.PatchGroupPatchBaselineMapping]?
        @Named("NextToken")
        public var nextToken: String?

        public init(mappings: [Amazon.SSM.PatchGroupPatchBaselineMapping]? = nil, nextToken: String? = nil) {
            self.mappings = mappings
            self.nextToken = nextToken
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribePatchPropertiesResult: Hashable, Sendable, JSON.Coded {
        @Named("Properties")
        public var properties: [[String: String]]?
        @Named("NextToken")
        public var nextToken: String?

        public init(properties: [[String: String]]? = nil, nextToken: String? = nil) {
            self.properties = properties
            self.nextToken = nextToken
        }
    }
}
