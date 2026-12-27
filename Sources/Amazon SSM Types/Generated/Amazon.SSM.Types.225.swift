import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceDataSyncItem: Hashable, Sendable, JSON.Coded {
        @Named("SyncName")
        public var syncName: String?
        @Named("SyncType")
        public var syncType: String?
        @Named("SyncSource")
        public var syncSource: Amazon.SSM.ResourceDataSyncSourceWithState?
        @Named("S3Destination")
        public var s3Destination: Amazon.SSM.ResourceDataSyncS3Destination?
        @Named("LastSyncTime")
        public var lastSyncTime: Double?
        @Named("LastSuccessfulSyncTime")
        public var lastSuccessfulSyncTime: Double?
        @Named("SyncLastModifiedTime")
        public var syncLastModifiedTime: Double?
        @Named("LastStatus")
        public var lastStatus: Amazon.SSM.ResourceDataSyncItem.LastStatus?
        @Named("SyncCreatedTime")
        public var syncCreatedTime: Double?
        @Named("LastSyncStatusMessage")
        public var lastSyncStatusMessage: String?

        public init(
            syncName: String? = nil,
            syncType: String? = nil,
            syncSource: Amazon.SSM.ResourceDataSyncSourceWithState? = nil,
            s3Destination: Amazon.SSM.ResourceDataSyncS3Destination? = nil,
            lastSyncTime: Double? = nil,
            lastSuccessfulSyncTime: Double? = nil,
            syncLastModifiedTime: Double? = nil,
            lastStatus: Amazon.SSM.ResourceDataSyncItem.LastStatus? = nil,
            syncCreatedTime: Double? = nil,
            lastSyncStatusMessage: String? = nil
        ) {
            self.syncName = syncName
            self.syncType = syncType
            self.syncSource = syncSource
            self.s3Destination = s3Destination
            self.lastSyncTime = lastSyncTime
            self.lastSuccessfulSyncTime = lastSuccessfulSyncTime
            self.syncLastModifiedTime = syncLastModifiedTime
            self.lastStatus = lastStatus
            self.syncCreatedTime = syncCreatedTime
            self.lastSyncStatusMessage = lastSyncStatusMessage
        }
    }
}

extension Amazon.SSM.ResourceDataSyncItem.LastStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Successful": .successful
            case "Failed": .failed
            case "InProgress": .inProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .successful: "Successful"
        case .failed: "Failed"
        case .inProgress: "InProgress"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.ResourceDataSyncItem {
    public enum LastStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case successful
        case failed
        case inProgress
        case other(String)
    }
}
