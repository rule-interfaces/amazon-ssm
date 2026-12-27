import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachmentContent: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Size")
        public var size: Int64?
        @Named("Hash")
        public var hash: String?
        @Named("HashType")
        public var hashType: String?
        @Named("Url")
        public var url: String?

        public init(name: String? = nil, size: Int64? = nil, hash: String? = nil, hashType: String? = nil, url: String? = nil) {
            self.name = name
            self.size = size
            self.hash = hash
            self.hashType = hashType
            self.url = url
        }
    }
}
