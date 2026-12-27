import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryItem: Hashable, Sendable, JSON.Coded {
        @Named("TypeName")
        public var typeName: String
        @Named("SchemaVersion")
        public var schemaVersion: String
        @Named("CaptureTime")
        public var captureTime: String
        @Named("ContentHash")
        public var contentHash: String?
        @Named("Content")
        public var content: [[String: String]]?
        @Named("Context")
        public var context: [String: String]?

        public init(typeName: String, schemaVersion: String, captureTime: String, contentHash: String? = nil, content: [[String: String]]? = nil, context: [String: String]? = nil) {
            self.typeName = typeName
            self.schemaVersion = schemaVersion
            self.captureTime = captureTime
            self.contentHash = contentHash
            self.content = content
            self.context = context
        }
    }
}
