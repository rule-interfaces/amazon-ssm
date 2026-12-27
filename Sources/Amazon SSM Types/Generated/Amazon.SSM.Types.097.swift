import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAssociationsResult: Hashable, Sendable, JSON.Coded {
        @Named("Associations")
        public var associations: [Amazon.SSM.Association]?
        @Named("NextToken")
        public var nextToken: String?

        public init(associations: [Amazon.SSM.Association]? = nil, nextToken: String? = nil) {
            self.associations = associations
            self.nextToken = nextToken
        }
    }
}
