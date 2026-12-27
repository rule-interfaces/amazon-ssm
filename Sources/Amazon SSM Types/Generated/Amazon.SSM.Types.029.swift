import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeAssociationExecutionsResult: Hashable, Sendable, JSON.Coded {
        @Named("AssociationExecutions")
        public var associationExecutions: [Amazon.SSM.AssociationExecution]?
        @Named("NextToken")
        public var nextToken: String?

        public init(associationExecutions: [Amazon.SSM.AssociationExecution]? = nil, nextToken: String? = nil) {
            self.associationExecutions = associationExecutions
            self.nextToken = nextToken
        }
    }
}
