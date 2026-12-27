import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeAvailablePatchesResult: Hashable, Sendable, JSON.Coded {
        @Named("Patches")
        public var patches: [Amazon.SSM.Patch]?
        @Named("NextToken")
        public var nextToken: String?

        public init(patches: [Amazon.SSM.Patch]? = nil, nextToken: String? = nil) {
            self.patches = patches
            self.nextToken = nextToken
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeDocumentResult: Hashable, Sendable, JSON.Coded {
        @Named("Document")
        public var document: Amazon.SSM.DocumentDescription?

        public init(document: Amazon.SSM.DocumentDescription? = nil) {
            self.document = document
        }
    }
}
