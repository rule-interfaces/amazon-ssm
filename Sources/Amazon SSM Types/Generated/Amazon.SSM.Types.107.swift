import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDocumentVersionsResult: Hashable, Sendable, JSON.Coded {
        @Named("DocumentVersions")
        public var documentVersions: [Amazon.SSM.DocumentVersionInfo]?
        @Named("NextToken")
        public var nextToken: String?

        public init(documentVersions: [Amazon.SSM.DocumentVersionInfo]? = nil, nextToken: String? = nil) {
            self.documentVersions = documentVersions
            self.nextToken = nextToken
        }
    }
}
