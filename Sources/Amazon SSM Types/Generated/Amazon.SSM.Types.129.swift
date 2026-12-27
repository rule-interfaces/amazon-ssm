import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterTargetWithMaintenanceWindowResult: Hashable, Sendable, JSON.Coded {
        @Named("WindowTargetId")
        public var windowTargetId: String?

        public init(windowTargetId: String? = nil) {
            self.windowTargetId = windowTargetId
        }
    }
}
