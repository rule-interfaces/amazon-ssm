import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInventoryEntriesResult: Hashable, Sendable, JSON.Coded {
        @Named("TypeName")
        public var typeName: String?
        @Named("InstanceId")
        public var instanceId: String?
        @Named("SchemaVersion")
        public var schemaVersion: String?
        @Named("CaptureTime")
        public var captureTime: String?
        @Named("Entries")
        public var entries: [[String: String]]?
        @Named("NextToken")
        public var nextToken: String?

        public init(typeName: String? = nil, instanceId: String? = nil, schemaVersion: String? = nil, captureTime: String? = nil, entries: [[String: String]]? = nil, nextToken: String? = nil) {
            self.typeName = typeName
            self.instanceId = instanceId
            self.schemaVersion = schemaVersion
            self.captureTime = captureTime
            self.entries = entries
            self.nextToken = nextToken
        }
    }
}
