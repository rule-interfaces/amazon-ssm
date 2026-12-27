import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccessTokenResponse: Hashable, Sendable, JSON.Coded {
        @Named("Credentials")
        public var credentials: Amazon.SSM.Credentials?
        @Named("AccessRequestStatus")
        public var accessRequestStatus: Amazon.SSM.GetAccessTokenResponse.AccessRequestStatus?

        public init(credentials: Amazon.SSM.Credentials? = nil, accessRequestStatus: Amazon.SSM.GetAccessTokenResponse.AccessRequestStatus? = nil) {
            self.credentials = credentials
            self.accessRequestStatus = accessRequestStatus
        }
    }
}

extension Amazon.SSM.GetAccessTokenResponse.AccessRequestStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Approved": .approved
            case "Rejected": .rejected
            case "Revoked": .revoked
            case "Expired": .expired
            case "Pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "Approved"
        case .rejected: "Rejected"
        case .revoked: "Revoked"
        case .expired: "Expired"
        case .pending: "Pending"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.GetAccessTokenResponse {
    public enum AccessRequestStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case revoked
        case expired
        case pending
        case other(String)
    }
}
