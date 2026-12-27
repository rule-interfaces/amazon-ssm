import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeDocumentPermissionResponse: Hashable, Sendable, JSON.Coded {
        @Named("AccountIds")
        public var accountIds: [String]?
        @Named("AccountSharingInfoList")
        public var accountSharingInfoList: [Amazon.SSM.AccountSharingInfo]?
        @Named("NextToken")
        public var nextToken: String?

        public init(accountIds: [String]? = nil, accountSharingInfoList: [Amazon.SSM.AccountSharingInfo]? = nil, nextToken: String? = nil) {
            self.accountIds = accountIds
            self.accountSharingInfoList = accountSharingInfoList
            self.nextToken = nextToken
        }
    }
}
