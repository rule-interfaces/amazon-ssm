import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeInstancePatchesResult: Hashable, Sendable, JSON.Coded {
        @Named("Patches")
        public var patches: [Amazon.SSM.PatchComplianceData]?
        @Named("NextToken")
        public var nextToken: String?

        public init(patches: [Amazon.SSM.PatchComplianceData]? = nil, nextToken: String? = nil) {
            self.patches = patches
            self.nextToken = nextToken
        }
    }
}
