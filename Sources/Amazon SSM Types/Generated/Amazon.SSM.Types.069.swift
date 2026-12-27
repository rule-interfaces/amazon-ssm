import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConnectionStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("Target")
        public var target: String?
        @Named("Status")
        public var status: Amazon.SSM.GetConnectionStatusResponse.Status?

        public init(target: String? = nil, status: Amazon.SSM.GetConnectionStatusResponse.Status? = nil) {
            self.target = target
            self.status = status
        }
    }
}

extension Amazon.SSM.GetConnectionStatusResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connected": .connected
            case "notconnected": .notconnected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connected: "connected"
        case .notconnected: "notconnected"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.GetConnectionStatusResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connected
        case notconnected
        case other(String)
    }
}
