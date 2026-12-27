import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstanceInformationStringFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String
        @Named("Values")
        public var values: [String]

        public init(key: String, values: [String]) {
            self.key = key
            self.values = values
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeInstanceInformationResult: Hashable, Sendable, JSON.Coded {
        @Named("InstanceInformationList")
        public var instanceInformationList: [Amazon.SSM.InstanceInformation]?
        @Named("NextToken")
        public var nextToken: String?

        public init(instanceInformationList: [Amazon.SSM.InstanceInformation]? = nil, nextToken: String? = nil) {
            self.instanceInformationList = instanceInformationList
            self.nextToken = nextToken
        }
    }
}
