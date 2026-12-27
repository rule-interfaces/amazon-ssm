import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryResultEntity: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String?
        @Named("Data")
        public var data: [String: Amazon.SSM.InventoryResultItem]?

        public init(id: String? = nil, data: [String: Amazon.SSM.InventoryResultItem]? = nil) {
            self.id = id
            self.data = data
        }
    }
}
