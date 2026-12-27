import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryItemSchema: Hashable, Sendable, JSON.Coded {
        @Named("TypeName")
        public var typeName: String
        @Named("Attributes")
        public var attributes: [Amazon.SSM.InventoryItemAttribute]
        @Named("Version")
        public var version: String?
        @Named("DisplayName")
        public var displayName: String?

        public init(typeName: String, attributes: [Amazon.SSM.InventoryItemAttribute], version: String? = nil, displayName: String? = nil) {
            self.typeName = typeName
            self.attributes = attributes
            self.version = version
            self.displayName = displayName
        }
    }
}
