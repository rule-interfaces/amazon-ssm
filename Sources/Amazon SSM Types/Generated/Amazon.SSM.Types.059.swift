import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribePatchBaselinesResult: Hashable, Sendable, JSON.Coded {
        @Named("BaselineIdentities")
        public var baselineIdentities: [Amazon.SSM.PatchBaselineIdentity]?
        @Named("NextToken")
        public var nextToken: String?

        public init(baselineIdentities: [Amazon.SSM.PatchBaselineIdentity]? = nil, nextToken: String? = nil) {
            self.baselineIdentities = baselineIdentities
            self.nextToken = nextToken
        }
    }
}
