import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeOwnerInfo: Hashable, Sendable, JSON.Coded {
        @Named("AccountId")
        public var accountId: String?
        @Named("OrganizationalUnitId")
        public var organizationalUnitId: String?
        @Named("OrganizationalUnitPath")
        public var organizationalUnitPath: String?

        public init(accountId: String? = nil, organizationalUnitId: String? = nil, organizationalUnitPath: String? = nil) {
            self.accountId = accountId
            self.organizationalUnitId = organizationalUnitId
            self.organizationalUnitPath = organizationalUnitPath
        }
    }
}
