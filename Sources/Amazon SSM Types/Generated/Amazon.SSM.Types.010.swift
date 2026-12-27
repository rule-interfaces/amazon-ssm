import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCloudConnectorResult: Hashable, Sendable, JSON.Coded {
        @Named("CloudConnectorId")
        public var cloudConnectorId: String?

        public init(cloudConnectorId: String? = nil) {
            self.cloudConnectorId = cloudConnectorId
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentRequires: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Version")
        public var version: String?
        @Named("RequireType")
        public var requireType: String?
        @Named("VersionName")
        public var versionName: String?

        public init(name: String, version: String? = nil, requireType: String? = nil, versionName: String? = nil) {
            self.name = name
            self.version = version
            self.requireType = requireType
            self.versionName = versionName
        }
    }
}
