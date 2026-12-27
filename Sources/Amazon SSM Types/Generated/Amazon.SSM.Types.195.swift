import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Session: Hashable, Sendable, JSON.Coded {
        @Named("SessionId")
        public var sessionId: String?
        @Named("Target")
        public var target: String?
        @Named("Status")
        public var status: Amazon.SSM.Session.Status?
        @Named("StartDate")
        public var startDate: Double?
        @Named("EndDate")
        public var endDate: Double?
        @Named("DocumentName")
        public var documentName: String?
        @Named("Owner")
        public var owner: String?
        @Named("Reason")
        public var reason: String?
        @Named("Details")
        public var details: String?
        @Named("OutputUrl")
        public var outputUrl: Amazon.SSM.SessionManagerOutputUrl?
        @Named("MaxSessionDuration")
        public var maxSessionDuration: String?
        @Named("AccessType")
        public var accessType: Amazon.SSM.Session.AccessType?

        public init(
            sessionId: String? = nil,
            target: String? = nil,
            status: Amazon.SSM.Session.Status? = nil,
            startDate: Double? = nil,
            endDate: Double? = nil,
            documentName: String? = nil,
            owner: String? = nil,
            reason: String? = nil,
            details: String? = nil,
            outputUrl: Amazon.SSM.SessionManagerOutputUrl? = nil,
            maxSessionDuration: String? = nil,
            accessType: Amazon.SSM.Session.AccessType? = nil
        ) {
            self.sessionId = sessionId
            self.target = target
            self.status = status
            self.startDate = startDate
            self.endDate = endDate
            self.documentName = documentName
            self.owner = owner
            self.reason = reason
            self.details = details
            self.outputUrl = outputUrl
            self.maxSessionDuration = maxSessionDuration
            self.accessType = accessType
        }
    }
}

extension Amazon.SSM.Session.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Connected": .connected
            case "Connecting": .connecting
            case "Disconnected": .disconnected
            case "Terminated": .terminated
            case "Terminating": .terminating
            case "Failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connected: "Connected"
        case .connecting: "Connecting"
        case .disconnected: "Disconnected"
        case .terminated: "Terminated"
        case .terminating: "Terminating"
        case .failed: "Failed"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.Session.AccessType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Standard": .standard
            case "JustInTime": .justInTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "Standard"
        case .justInTime: "JustInTime"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.Session {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connected
        case connecting
        case disconnected
        case terminated
        case terminating
        case failed
        case other(String)
    }
}

extension Amazon.SSM.Session {
    public enum AccessType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case justInTime
        case other(String)
    }
}
