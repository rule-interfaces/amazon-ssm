import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeActivationsResult: Hashable, Sendable, JSON.Coded {
        @Named("ActivationList")
        public var activationList: [Amazon.SSM.Activation]?
        @Named("NextToken")
        public var nextToken: String?

        public init(activationList: [Amazon.SSM.Activation]? = nil, nextToken: String? = nil) {
            self.activationList = activationList
            self.nextToken = nextToken
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeAssociationResult: Hashable, Sendable, JSON.Coded {
        @Named("AssociationDescription")
        public var associationDescription: Amazon.SSM.AssociationDescription?

        public init(associationDescription: Amazon.SSM.AssociationDescription? = nil) {
            self.associationDescription = associationDescription
        }
    }
}
