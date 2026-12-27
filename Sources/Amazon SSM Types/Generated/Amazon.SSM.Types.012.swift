import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDocumentResult: Hashable, Sendable, JSON.Coded {
        @Named("DocumentDescription")
        public var documentDescription: Amazon.SSM.DocumentDescription?

        public init(documentDescription: Amazon.SSM.DocumentDescription? = nil) {
            self.documentDescription = documentDescription
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMaintenanceWindowResult: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String?

        public init(windowId: String? = nil) {
            self.windowId = windowId
        }
    }
}
