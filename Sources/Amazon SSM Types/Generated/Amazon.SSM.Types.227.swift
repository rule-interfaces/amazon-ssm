import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowAutomationParameters: Hashable, Sendable, JSON.Coded {
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("Parameters")
        public var parameters: [String: [String]]?

        public init(documentVersion: String? = nil, parameters: [String: [String]]? = nil) {
            self.documentVersion = documentVersion
            self.parameters = parameters
        }
    }
}
