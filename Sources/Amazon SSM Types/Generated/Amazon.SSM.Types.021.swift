import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteMaintenanceWindowResult: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String?

        public init(windowId: String? = nil) {
            self.windowId = windowId
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteParametersResult: Hashable, Sendable, JSON.Coded {
        @Named("DeletedParameters")
        public var deletedParameters: [String]?
        @Named("InvalidParameters")
        public var invalidParameters: [String]?

        public init(deletedParameters: [String]? = nil, invalidParameters: [String]? = nil) {
            self.deletedParameters = deletedParameters
            self.invalidParameters = invalidParameters
        }
    }
}
