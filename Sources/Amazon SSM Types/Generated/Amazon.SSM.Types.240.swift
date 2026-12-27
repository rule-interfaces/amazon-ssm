import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceDataSyncOrganizationalUnit: Hashable, Sendable, JSON.Coded {
        @Named("OrganizationalUnitId")
        public var organizationalUnitId: String?

        public init(organizationalUnitId: String? = nil) {
            self.organizationalUnitId = organizationalUnitId
        }
    }
}
