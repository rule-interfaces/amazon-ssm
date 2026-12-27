import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsMetadata: Hashable, Sendable, JSON.Coded {
        @Named("ResourceId")
        public var resourceId: String?
        @Named("OpsMetadataArn")
        public var opsMetadataArn: String?
        @Named("LastModifiedDate")
        public var lastModifiedDate: Double?
        @Named("LastModifiedUser")
        public var lastModifiedUser: String?
        @Named("CreationDate")
        public var creationDate: Double?

        public init(resourceId: String? = nil, opsMetadataArn: String? = nil, lastModifiedDate: Double? = nil, lastModifiedUser: String? = nil, creationDate: Double? = nil) {
            self.resourceId = resourceId
            self.opsMetadataArn = opsMetadataArn
            self.lastModifiedDate = lastModifiedDate
            self.lastModifiedUser = lastModifiedUser
            self.creationDate = creationDate
        }
    }
}
