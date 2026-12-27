import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAssociationBatchResult: Hashable, Sendable, JSON.Coded {
        @Named("Successful")
        public var successful: [Amazon.SSM.AssociationDescription]?
        @Named("Failed")
        public var failed: [Amazon.SSM.FailedCreateAssociation]?

        public init(successful: [Amazon.SSM.AssociationDescription]? = nil, failed: [Amazon.SSM.FailedCreateAssociation]? = nil) {
            self.successful = successful
            self.failed = failed
        }
    }
}
