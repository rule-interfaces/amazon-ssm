import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeInstancePropertiesResult: Hashable, Sendable, JSON.Coded {
        @Named("InstanceProperties")
        public var instanceProperties: [Amazon.SSM.InstanceProperty]?
        @Named("NextToken")
        public var nextToken: String?

        public init(instanceProperties: [Amazon.SSM.InstanceProperty]? = nil, nextToken: String? = nil) {
            self.instanceProperties = instanceProperties
            self.nextToken = nextToken
        }
    }
}
