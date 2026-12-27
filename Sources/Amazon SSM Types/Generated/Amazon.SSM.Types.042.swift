import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeInstancePatchStatesForPatchGroupResult: Hashable, Sendable, JSON.Coded {
        @Named("InstancePatchStates")
        public var instancePatchStates: [Amazon.SSM.InstancePatchState]?
        @Named("NextToken")
        public var nextToken: String?

        public init(instancePatchStates: [Amazon.SSM.InstancePatchState]? = nil, nextToken: String? = nil) {
            self.instancePatchStates = instancePatchStates
            self.nextToken = nextToken
        }
    }
}
