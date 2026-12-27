import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAssociationVersionsResult: Hashable, Sendable, JSON.Coded {
        @Named("AssociationVersions")
        public var associationVersions: [Amazon.SSM.AssociationVersionInfo]?
        @Named("NextToken")
        public var nextToken: String?

        public init(associationVersions: [Amazon.SSM.AssociationVersionInfo]? = nil, nextToken: String? = nil) {
            self.associationVersions = associationVersions
            self.nextToken = nextToken
        }
    }
}
