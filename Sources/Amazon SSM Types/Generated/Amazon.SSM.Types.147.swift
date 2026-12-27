import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAssociationStatusResult: Hashable, Sendable, JSON.Coded {
        @Named("AssociationDescription")
        public var associationDescription: Amazon.SSM.AssociationDescription?

        public init(associationDescription: Amazon.SSM.AssociationDescription? = nil) {
            self.associationDescription = associationDescription
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCloudConnectorResult: Hashable, Sendable, JSON.Coded {
        @Named("CloudConnectorId")
        public var cloudConnectorId: String?

        public init(cloudConnectorId: String? = nil) {
            self.cloudConnectorId = cloudConnectorId
        }
    }
}
