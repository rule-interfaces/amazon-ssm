import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryGroup: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Filters")
        public var filters: [Amazon.SSM.InventoryFilter]

        public init(name: String, filters: [Amazon.SSM.InventoryFilter]) {
            self.name = name
            self.filters = filters
        }
    }
}
