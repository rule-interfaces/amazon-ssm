import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryDeletionStatusItem: Hashable, Sendable, JSON.Coded {
        @Named("DeletionId")
        public var deletionId: String?
        @Named("TypeName")
        public var typeName: String?
        @Named("DeletionStartTime")
        public var deletionStartTime: Double?
        @Named("LastStatus")
        public var lastStatus: Amazon.SSM.InventoryDeletionStatusItem.LastStatus?
        @Named("LastStatusMessage")
        public var lastStatusMessage: String?
        @Named("DeletionSummary")
        public var deletionSummary: Amazon.SSM.InventoryDeletionSummary?
        @Named("LastStatusUpdateTime")
        public var lastStatusUpdateTime: Double?

        public init(
            deletionId: String? = nil,
            typeName: String? = nil,
            deletionStartTime: Double? = nil,
            lastStatus: Amazon.SSM.InventoryDeletionStatusItem.LastStatus? = nil,
            lastStatusMessage: String? = nil,
            deletionSummary: Amazon.SSM.InventoryDeletionSummary? = nil,
            lastStatusUpdateTime: Double? = nil
        ) {
            self.deletionId = deletionId
            self.typeName = typeName
            self.deletionStartTime = deletionStartTime
            self.lastStatus = lastStatus
            self.lastStatusMessage = lastStatusMessage
            self.deletionSummary = deletionSummary
            self.lastStatusUpdateTime = lastStatusUpdateTime
        }
    }
}

extension Amazon.SSM.InventoryDeletionStatusItem.LastStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "InProgress": .inProgress
            case "Complete": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "InProgress"
        case .complete: "Complete"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.InventoryDeletionStatusItem {
    public enum LastStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case complete
        case other(String)
    }
}
