import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationConfig: Hashable, Sendable, JSON.Coded {
        @Named("NotificationArn")
        public var notificationArn: String?
        @Named("NotificationEvents")
        public var notificationEvents: [Amazon.SSM.NotificationConfig.NotificationEvents]?
        @Named("NotificationType")
        public var notificationType: Amazon.SSM.NotificationConfig.NotificationType?

        public init(
            notificationArn: String? = nil,
            notificationEvents: [Amazon.SSM.NotificationConfig.NotificationEvents]? = nil,
            notificationType: Amazon.SSM.NotificationConfig.NotificationType? = nil
        ) {
            self.notificationArn = notificationArn
            self.notificationEvents = notificationEvents
            self.notificationType = notificationType
        }
    }
}

extension Amazon.SSM.NotificationConfig.NotificationEvents {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "All": .all
            case "InProgress": .inProgress
            case "Success": .success
            case "TimedOut": .timedOut
            case "Cancelled": .cancelled
            case "Failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "All"
        case .inProgress: "InProgress"
        case .success: "Success"
        case .timedOut: "TimedOut"
        case .cancelled: "Cancelled"
        case .failed: "Failed"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.NotificationConfig.NotificationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Command": .command
            case "Invocation": .invocation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .command: "Command"
        case .invocation: "Invocation"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.NotificationConfig {
    public enum NotificationEvents: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case inProgress
        case success
        case timedOut
        case cancelled
        case failed
        case other(String)
    }
}

extension Amazon.SSM.NotificationConfig {
    public enum NotificationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case command
        case invocation
        case other(String)
    }
}
