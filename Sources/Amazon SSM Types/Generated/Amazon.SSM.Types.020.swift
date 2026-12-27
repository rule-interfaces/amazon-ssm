import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteCloudConnectorResult: Hashable, Sendable, JSON.Coded {
        @Named("CloudConnectorId")
        public var cloudConnectorId: String?

        public init(cloudConnectorId: String? = nil) {
            self.cloudConnectorId = cloudConnectorId
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteInventoryResult: Hashable, Sendable, JSON.Coded {
        @Named("DeletionId")
        public var deletionId: String?
        @Named("TypeName")
        public var typeName: String?
        @Named("DeletionSummary")
        public var deletionSummary: Amazon.SSM.InventoryDeletionSummary?

        public init(deletionId: String? = nil, typeName: String? = nil, deletionSummary: Amazon.SSM.InventoryDeletionSummary? = nil) {
            self.deletionId = deletionId
            self.typeName = typeName
            self.deletionSummary = deletionSummary
        }
    }
}
