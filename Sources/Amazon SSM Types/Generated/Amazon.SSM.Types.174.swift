import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountSharingInfo: Hashable, Sendable, JSON.Coded {
        @Named("AccountId")
        public var accountId: String?
        @Named("SharedDocumentVersion")
        public var sharedDocumentVersion: String?

        public init(accountId: String? = nil, sharedDocumentVersion: String? = nil) {
            self.accountId = accountId
            self.sharedDocumentVersion = sharedDocumentVersion
        }
    }
}
