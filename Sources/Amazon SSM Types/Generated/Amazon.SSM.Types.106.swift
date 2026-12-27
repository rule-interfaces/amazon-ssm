import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDocumentMetadataHistoryResponse: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("Author")
        public var author: String?
        @Named("Metadata")
        public var metadata: Amazon.SSM.DocumentMetadataResponseInfo?
        @Named("NextToken")
        public var nextToken: String?

        public init(name: String? = nil, documentVersion: String? = nil, author: String? = nil, metadata: Amazon.SSM.DocumentMetadataResponseInfo? = nil, nextToken: String? = nil) {
            self.name = name
            self.documentVersion = documentVersion
            self.author = author
            self.metadata = metadata
            self.nextToken = nextToken
        }
    }
}
