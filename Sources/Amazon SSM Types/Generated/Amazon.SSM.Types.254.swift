import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryResultItem: Hashable, Sendable, JSON.Coded {
        @Named("TypeName")
        public var typeName: String
        @Named("SchemaVersion")
        public var schemaVersion: String
        @Named("Content")
        public var content: [[String: String]]
        @Named("CaptureTime")
        public var captureTime: String?
        @Named("ContentHash")
        public var contentHash: String?

        public init(typeName: String, schemaVersion: String, content: [[String: String]], captureTime: String? = nil, contentHash: String? = nil) {
            self.typeName = typeName
            self.schemaVersion = schemaVersion
            self.content = content
            self.captureTime = captureTime
            self.contentHash = contentHash
        }
    }
}
