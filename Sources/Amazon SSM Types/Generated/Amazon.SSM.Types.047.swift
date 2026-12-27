import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeInventoryDeletionsResult: Hashable, Sendable, JSON.Coded {
        @Named("InventoryDeletions")
        public var inventoryDeletions: [Amazon.SSM.InventoryDeletionStatusItem]?
        @Named("NextToken")
        public var nextToken: String?

        public init(inventoryDeletions: [Amazon.SSM.InventoryDeletionStatusItem]? = nil, nextToken: String? = nil) {
            self.inventoryDeletions = inventoryDeletions
            self.nextToken = nextToken
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String?
        @Named("Values")
        public var values: [String]?

        public init(key: String? = nil, values: [String]? = nil) {
            self.key = key
            self.values = values
        }
    }
}
