import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePatchBaselineResult: Hashable, Sendable, JSON.Coded {
        @Named("BaselineId")
        public var baselineId: String?

        public init(baselineId: String? = nil) {
            self.baselineId = baselineId
        }
    }
}
