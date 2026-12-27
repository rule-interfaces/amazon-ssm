import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResourceDataSyncResult: Hashable, Sendable, JSON.Coded {
        @Named("ResourceDataSyncItems")
        public var resourceDataSyncItems: [Amazon.SSM.ResourceDataSyncItem]?
        @Named("NextToken")
        public var nextToken: String?

        public init(resourceDataSyncItems: [Amazon.SSM.ResourceDataSyncItem]? = nil, nextToken: String? = nil) {
            self.resourceDataSyncItems = resourceDataSyncItems
            self.nextToken = nextToken
        }
    }
}
