import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCalendarStateResponse: Hashable, Sendable, JSON.Coded {
        @Named("State")
        public var state: Amazon.SSM.GetCalendarStateResponse.State?
        @Named("AtTime")
        public var atTime: String?
        @Named("NextTransitionTime")
        public var nextTransitionTime: String?

        public init(state: Amazon.SSM.GetCalendarStateResponse.State? = nil, atTime: String? = nil, nextTransitionTime: String? = nil) {
            self.state = state
            self.atTime = atTime
            self.nextTransitionTime = nextTransitionTime
        }
    }
}

extension Amazon.SSM.GetCalendarStateResponse.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "CLOSED": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .closed: "CLOSED"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.GetCalendarStateResponse {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(String)
    }
}
