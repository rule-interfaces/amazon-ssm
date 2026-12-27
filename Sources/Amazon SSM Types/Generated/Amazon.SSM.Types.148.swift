import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDocumentResult: Hashable, Sendable, JSON.Coded {
        @Named("DocumentDescription")
        public var documentDescription: Amazon.SSM.DocumentDescription?

        public init(documentDescription: Amazon.SSM.DocumentDescription? = nil) {
            self.documentDescription = documentDescription
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDocumentDefaultVersionResult: Hashable, Sendable, JSON.Coded {
        @Named("Description")
        public var description: Amazon.SSM.DocumentDefaultVersionDescription?

        public init(description: Amazon.SSM.DocumentDefaultVersionDescription? = nil) {
            self.description = description
        }
    }
}
