import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeEffectiveInstanceAssociationsResult: Hashable, Sendable, JSON.Coded {
        @Named("Associations")
        public var associations: [Amazon.SSM.InstanceAssociation]?
        @Named("NextToken")
        public var nextToken: String?

        public init(associations: [Amazon.SSM.InstanceAssociation]? = nil, nextToken: String? = nil) {
            self.associations = associations
            self.nextToken = nextToken
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeEffectivePatchesForPatchBaselineResult: Hashable, Sendable, JSON.Coded {
        @Named("EffectivePatches")
        public var effectivePatches: [Amazon.SSM.EffectivePatch]?
        @Named("NextToken")
        public var nextToken: String?

        public init(effectivePatches: [Amazon.SSM.EffectivePatch]? = nil, nextToken: String? = nil) {
            self.effectivePatches = effectivePatches
            self.nextToken = nextToken
        }
    }
}
