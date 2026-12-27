import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchGroupPatchBaselineMapping: Hashable, Sendable, JSON.Coded {
        @Named("PatchGroup")
        public var patchGroup: String?
        @Named("BaselineIdentity")
        public var baselineIdentity: Amazon.SSM.PatchBaselineIdentity?

        public init(patchGroup: String? = nil, baselineIdentity: Amazon.SSM.PatchBaselineIdentity? = nil) {
            self.patchGroup = patchGroup
            self.baselineIdentity = baselineIdentity
        }
    }
}
