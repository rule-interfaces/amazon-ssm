import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsAggregator: Hashable, Sendable, JSON.Coded {
        @Named("AggregatorType")
        public var aggregatorType: String?
        @Named("TypeName")
        public var typeName: String?
        @Named("AttributeName")
        public var attributeName: String?
        @Named("Values")
        public var values: [String: String]?
        @Named("Filters")
        public var filters: [Amazon.SSM.OpsFilter]?
        @Named("Aggregators")
        public var aggregators: [Amazon.SSM.OpsAggregator]?

        public init(
            aggregatorType: String? = nil,
            typeName: String? = nil,
            attributeName: String? = nil,
            values: [String: String]? = nil,
            filters: [Amazon.SSM.OpsFilter]? = nil,
            aggregators: [Amazon.SSM.OpsAggregator]? = nil
        ) {
            self.aggregatorType = aggregatorType
            self.typeName = typeName
            self.attributeName = attributeName
            self.values = values
            self.filters = filters
            self.aggregators = aggregators
        }
    }
}
