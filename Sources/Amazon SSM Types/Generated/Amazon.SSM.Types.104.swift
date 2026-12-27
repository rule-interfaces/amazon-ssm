import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListComplianceItemsResult: Hashable, Sendable, JSON.Coded {
        @Named("ComplianceItems")
        public var complianceItems: [Amazon.SSM.ComplianceItem]?
        @Named("NextToken")
        public var nextToken: String?

        public init(complianceItems: [Amazon.SSM.ComplianceItem]? = nil, nextToken: String? = nil) {
            self.complianceItems = complianceItems
            self.nextToken = nextToken
        }
    }
}
