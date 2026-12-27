import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EffectivePatch: Hashable, Sendable, JSON.Coded {
        @Named("Patch")
        public var patch: Amazon.SSM.Patch?
        @Named("PatchStatus")
        public var patchStatus: Amazon.SSM.PatchStatus?

        public init(patch: Amazon.SSM.Patch? = nil, patchStatus: Amazon.SSM.PatchStatus? = nil) {
            self.patch = patch
            self.patchStatus = patchStatus
        }
    }
}
