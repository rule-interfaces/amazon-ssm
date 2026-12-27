import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentKeyValuesFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String?
        @Named("Values")
        public var values: [String]?

        public init(key: String? = nil, values: [String]? = nil) {
            self.key = key
            self.values = values
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDocumentsResult: Hashable, Sendable, JSON.Coded {
        @Named("DocumentIdentifiers")
        public var documentIdentifiers: [Amazon.SSM.DocumentIdentifier]?
        @Named("NextToken")
        public var nextToken: String?

        public init(documentIdentifiers: [Amazon.SSM.DocumentIdentifier]? = nil, nextToken: String? = nil) {
            self.documentIdentifiers = documentIdentifiers
            self.nextToken = nextToken
        }
    }
}
