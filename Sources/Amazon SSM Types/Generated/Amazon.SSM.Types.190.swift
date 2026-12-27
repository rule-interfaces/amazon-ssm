import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowIdentityForTarget: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String?
        @Named("Name")
        public var name: String?

        public init(windowId: String? = nil, name: String? = nil) {
            self.windowId = windowId
            self.name = name
        }
    }
}
