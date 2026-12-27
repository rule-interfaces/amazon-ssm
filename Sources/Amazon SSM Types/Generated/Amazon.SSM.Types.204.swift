import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsItem: Hashable, Sendable, JSON.Coded {
        @Named("CreatedBy")
        public var createdBy: String?
        @Named("OpsItemType")
        public var opsItemType: String?
        @Named("CreatedTime")
        public var createdTime: Double?
        @Named("Description")
        public var description: String?
        @Named("LastModifiedBy")
        public var lastModifiedBy: String?
        @Named("LastModifiedTime")
        public var lastModifiedTime: Double?
        @Named("Notifications")
        public var notifications: [Amazon.SSM.OpsItemNotification]?
        @Named("Priority")
        public var priority: Int32?
        @Named("RelatedOpsItems")
        public var relatedOpsItems: [Amazon.SSM.RelatedOpsItem]?
        @Named("Status")
        public var status: Amazon.SSM.OpsItem.Status?
        @Named("OpsItemId")
        public var opsItemId: String?
        @Named("Version")
        public var version: String?
        @Named("Title")
        public var title: String?
        @Named("Source")
        public var source: String?
        @Named("OperationalData")
        public var operationalData: [String: Amazon.SSM.OpsItemDataValue]?
        @Named("Category")
        public var category: String?
        @Named("Severity")
        public var severity: String?
        @Named("ActualStartTime")
        public var actualStartTime: Double?
        @Named("ActualEndTime")
        public var actualEndTime: Double?
        @Named("PlannedStartTime")
        public var plannedStartTime: Double?
        @Named("PlannedEndTime")
        public var plannedEndTime: Double?
        @Named("OpsItemArn")
        public var opsItemArn: String?

        public init(
            createdBy: String? = nil,
            opsItemType: String? = nil,
            createdTime: Double? = nil,
            description: String? = nil,
            lastModifiedBy: String? = nil,
            lastModifiedTime: Double? = nil,
            notifications: [Amazon.SSM.OpsItemNotification]? = nil,
            priority: Int32? = nil,
            relatedOpsItems: [Amazon.SSM.RelatedOpsItem]? = nil,
            status: Amazon.SSM.OpsItem.Status? = nil,
            opsItemId: String? = nil,
            version: String? = nil,
            title: String? = nil,
            source: String? = nil,
            operationalData: [String: Amazon.SSM.OpsItemDataValue]? = nil,
            category: String? = nil,
            severity: String? = nil,
            actualStartTime: Double? = nil,
            actualEndTime: Double? = nil,
            plannedStartTime: Double? = nil,
            plannedEndTime: Double? = nil,
            opsItemArn: String? = nil
        ) {
            self.createdBy = createdBy
            self.opsItemType = opsItemType
            self.createdTime = createdTime
            self.description = description
            self.lastModifiedBy = lastModifiedBy
            self.lastModifiedTime = lastModifiedTime
            self.notifications = notifications
            self.priority = priority
            self.relatedOpsItems = relatedOpsItems
            self.status = status
            self.opsItemId = opsItemId
            self.version = version
            self.title = title
            self.source = source
            self.operationalData = operationalData
            self.category = category
            self.severity = severity
            self.actualStartTime = actualStartTime
            self.actualEndTime = actualEndTime
            self.plannedStartTime = plannedStartTime
            self.plannedEndTime = plannedEndTime
            self.opsItemArn = opsItemArn
        }
    }
}

extension Amazon.SSM.OpsItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Open": .open
            case "InProgress": .inProgress
            case "Resolved": .resolved
            case "Pending": .pending
            case "TimedOut": .timedOut
            case "Cancelling": .cancelling
            case "Cancelled": .cancelled
            case "Failed": .failed
            case "CompletedWithSuccess": .completedWithSuccess
            case "CompletedWithFailure": .completedWithFailure
            case "Scheduled": .scheduled
            case "RunbookInProgress": .runbookInProgress
            case "PendingChangeCalendarOverride": .pendingChangeCalendarOverride
            case "ChangeCalendarOverrideApproved": .changeCalendarOverrideApproved
            case "ChangeCalendarOverrideRejected": .changeCalendarOverrideRejected
            case "PendingApproval": .pendingApproval
            case "Approved": .approved
            case "Revoked": .revoked
            case "Rejected": .rejected
            case "Closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "Open"
        case .inProgress: "InProgress"
        case .resolved: "Resolved"
        case .pending: "Pending"
        case .timedOut: "TimedOut"
        case .cancelling: "Cancelling"
        case .cancelled: "Cancelled"
        case .failed: "Failed"
        case .completedWithSuccess: "CompletedWithSuccess"
        case .completedWithFailure: "CompletedWithFailure"
        case .scheduled: "Scheduled"
        case .runbookInProgress: "RunbookInProgress"
        case .pendingChangeCalendarOverride: "PendingChangeCalendarOverride"
        case .changeCalendarOverrideApproved: "ChangeCalendarOverrideApproved"
        case .changeCalendarOverrideRejected: "ChangeCalendarOverrideRejected"
        case .pendingApproval: "PendingApproval"
        case .approved: "Approved"
        case .revoked: "Revoked"
        case .rejected: "Rejected"
        case .closed: "Closed"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.OpsItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case inProgress
        case resolved
        case pending
        case timedOut
        case cancelling
        case cancelled
        case failed
        case completedWithSuccess
        case completedWithFailure
        case scheduled
        case runbookInProgress
        case pendingChangeCalendarOverride
        case changeCalendarOverrideApproved
        case changeCalendarOverrideRejected
        case pendingApproval
        case approved
        case revoked
        case rejected
        case closed
        case other(String)
    }
}
