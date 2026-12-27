import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterDefaultPatchBaselineResult: Hashable, Sendable, JSON.Coded {
        @Named("BaselineId")
        public var baselineId: String?

        public init(baselineId: String? = nil) {
            self.baselineId = baselineId
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterPatchBaselineForPatchGroupResult: Hashable, Sendable, JSON.Coded {
        @Named("BaselineId")
        public var baselineId: String?
        @Named("PatchGroup")
        public var patchGroup: String?

        public init(baselineId: String? = nil, patchGroup: String? = nil) {
            self.baselineId = baselineId
            self.patchGroup = patchGroup
        }
    }
}
