import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsItemRelatedItemSummary: Hashable, Sendable, JSON.Coded {
        @Named("OpsItemId")
        public var opsItemId: String?
        @Named("AssociationId")
        public var associationId: String?
        @Named("ResourceType")
        public var resourceType: String?
        @Named("AssociationType")
        public var associationType: String?
        @Named("ResourceUri")
        public var resourceUri: String?
        @Named("CreatedBy")
        public var createdBy: Amazon.SSM.OpsItemIdentity?
        @Named("CreatedTime")
        public var createdTime: Double?
        @Named("LastModifiedBy")
        public var lastModifiedBy: Amazon.SSM.OpsItemIdentity?
        @Named("LastModifiedTime")
        public var lastModifiedTime: Double?

        public init(
            opsItemId: String? = nil,
            associationId: String? = nil,
            resourceType: String? = nil,
            associationType: String? = nil,
            resourceUri: String? = nil,
            createdBy: Amazon.SSM.OpsItemIdentity? = nil,
            createdTime: Double? = nil,
            lastModifiedBy: Amazon.SSM.OpsItemIdentity? = nil,
            lastModifiedTime: Double? = nil
        ) {
            self.opsItemId = opsItemId
            self.associationId = associationId
            self.resourceType = resourceType
            self.associationType = associationType
            self.resourceUri = resourceUri
            self.createdBy = createdBy
            self.createdTime = createdTime
            self.lastModifiedBy = lastModifiedBy
            self.lastModifiedTime = lastModifiedTime
        }
    }
}
