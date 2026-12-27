import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryAggregator: Hashable, Sendable, JSON.Coded {
        @Named("Expression")
        public var expression: String?
        @Named("Aggregators")
        public var aggregators: [Amazon.SSM.InventoryAggregator]?
        @Named("Groups")
        public var groups: [Amazon.SSM.InventoryGroup]?

        public init(expression: String? = nil, aggregators: [Amazon.SSM.InventoryAggregator]? = nil, groups: [Amazon.SSM.InventoryGroup]? = nil) {
            self.expression = expression
            self.aggregators = aggregators
            self.groups = groups
        }
    }
}
