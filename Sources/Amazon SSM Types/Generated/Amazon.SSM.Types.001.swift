import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tag: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String
        @Named("Value")
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociateOpsItemRelatedItemResponse: Hashable, Sendable, JSON.Coded {
        @Named("AssociationId")
        public var associationId: String?

        public init(associationId: String? = nil) {
            self.associationId = associationId
        }
    }
}
