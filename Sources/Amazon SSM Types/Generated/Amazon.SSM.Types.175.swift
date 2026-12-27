import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstanceAssociation: Hashable, Sendable, JSON.Coded {
        @Named("AssociationId")
        public var associationId: String?
        @Named("InstanceId")
        public var instanceId: String?
        @Named("Content")
        public var content: String?
        @Named("AssociationVersion")
        public var associationVersion: String?

        public init(associationId: String? = nil, instanceId: String? = nil, content: String? = nil, associationVersion: String? = nil) {
            self.associationId = associationId
            self.instanceId = instanceId
            self.content = content
            self.associationVersion = associationVersion
        }
    }
}
