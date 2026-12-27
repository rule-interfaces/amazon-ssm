import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentDefaultVersionDescription: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("DefaultVersion")
        public var defaultVersion: String?
        @Named("DefaultVersionName")
        public var defaultVersionName: String?

        public init(name: String? = nil, defaultVersion: String? = nil, defaultVersionName: String? = nil) {
            self.name = name
            self.defaultVersion = defaultVersion
            self.defaultVersionName = defaultVersionName
        }
    }
}
