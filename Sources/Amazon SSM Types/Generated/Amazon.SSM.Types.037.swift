import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeInstanceAssociationsStatusResult: Hashable, Sendable, JSON.Coded {
        @Named("InstanceAssociationStatusInfos")
        public var instanceAssociationStatusInfos: [Amazon.SSM.InstanceAssociationStatusInfo]?
        @Named("NextToken")
        public var nextToken: String?

        public init(instanceAssociationStatusInfos: [Amazon.SSM.InstanceAssociationStatusInfo]? = nil, nextToken: String? = nil) {
            self.instanceAssociationStatusInfos = instanceAssociationStatusInfos
            self.nextToken = nextToken
        }
    }
}
