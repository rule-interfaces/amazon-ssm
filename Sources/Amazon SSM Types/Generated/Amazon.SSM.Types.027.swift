import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeAssociationExecutionTargetsResult: Hashable, Sendable, JSON.Coded {
        @Named("AssociationExecutionTargets")
        public var associationExecutionTargets: [Amazon.SSM.AssociationExecutionTarget]?
        @Named("NextToken")
        public var nextToken: String?

        public init(associationExecutionTargets: [Amazon.SSM.AssociationExecutionTarget]? = nil, nextToken: String? = nil) {
            self.associationExecutionTargets = associationExecutionTargets
            self.nextToken = nextToken
        }
    }
}
