import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultAttribute: Hashable, Sendable, JSON.Coded {
        @Named("TypeName")
        public var typeName: String

        public init(typeName: String) {
            self.typeName = typeName
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInventoryResult: Hashable, Sendable, JSON.Coded {
        @Named("Entities")
        public var entities: [Amazon.SSM.InventoryResultEntity]?
        @Named("NextToken")
        public var nextToken: String?

        public init(entities: [Amazon.SSM.InventoryResultEntity]? = nil, nextToken: String? = nil) {
            self.entities = entities
            self.nextToken = nextToken
        }
    }
}
