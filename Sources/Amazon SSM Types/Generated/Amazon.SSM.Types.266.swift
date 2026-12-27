import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureSubscription: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String
        @Named("DisplayName")
        public var displayName: String?

        public init(id: String, displayName: String? = nil) {
            self.id = id
            self.displayName = displayName
        }
    }
}
