import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachmentInformation: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}
