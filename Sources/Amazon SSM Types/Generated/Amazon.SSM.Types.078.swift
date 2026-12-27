import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInventorySchemaResult: Hashable, Sendable, JSON.Coded {
        @Named("Schemas")
        public var schemas: [Amazon.SSM.InventoryItemSchema]?
        @Named("NextToken")
        public var nextToken: String?

        public init(schemas: [Amazon.SSM.InventoryItemSchema]? = nil, nextToken: String? = nil) {
            self.schemas = schemas
            self.nextToken = nextToken
        }
    }
}
