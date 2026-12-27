import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FailedCreateAssociation: Hashable, Sendable, JSON.Coded {
        @Named("Entry")
        public var entry: Amazon.SSM.CreateAssociationBatchRequestEntry?
        @Named("Message")
        public var message: String?
        @Named("Fault")
        public var fault: Amazon.SSM.FailedCreateAssociation.Fault?

        public init(entry: Amazon.SSM.CreateAssociationBatchRequestEntry? = nil, message: String? = nil, fault: Amazon.SSM.FailedCreateAssociation.Fault? = nil) {
            self.entry = entry
            self.message = message
            self.fault = fault
        }
    }
}

extension Amazon.SSM.FailedCreateAssociation.Fault {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Client": .client
            case "Server": .server
            case "Unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .client: "Client"
        case .server: "Server"
        case .unknown: "Unknown"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.FailedCreateAssociation {
    public enum Fault: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case unknown
        case other(String)
    }
}
