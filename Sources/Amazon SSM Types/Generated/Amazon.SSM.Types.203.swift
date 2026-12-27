import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlarmStateInformation: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("State")
        public var state: Amazon.SSM.AlarmStateInformation.State

        public init(name: String, state: Amazon.SSM.AlarmStateInformation.State) {
            self.name = name
            self.state = state
        }
    }
}

extension Amazon.SSM.AlarmStateInformation.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN": .unknown
            case "ALARM": .alarm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "UNKNOWN"
        case .alarm: "ALARM"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.AlarmStateInformation {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case alarm
        case other(String)
    }
}
