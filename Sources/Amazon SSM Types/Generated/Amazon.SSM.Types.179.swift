import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstancePatchState: Hashable, Sendable, JSON.Coded {
        @Named("InstanceId")
        public var instanceId: String
        @Named("PatchGroup")
        public var patchGroup: String
        @Named("BaselineId")
        public var baselineId: String
        @Named("OperationStartTime")
        public var operationStartTime: Double
        @Named("OperationEndTime")
        public var operationEndTime: Double
        @Named("Operation")
        public var operation: Amazon.SSM.InstancePatchState.Operation
        @Named("SnapshotId")
        public var snapshotId: String?
        @Named("InstallOverrideList")
        public var installOverrideList: String?
        @Named("OwnerInformation")
        public var ownerInformation: String?
        @Named("InstalledCount")
        public var installedCount: Int32?
        @Named("InstalledOtherCount")
        public var installedOtherCount: Int32?
        @Named("InstalledPendingRebootCount")
        public var installedPendingRebootCount: Int32?
        @Named("InstalledRejectedCount")
        public var installedRejectedCount: Int32?
        @Named("MissingCount")
        public var missingCount: Int32?
        @Named("FailedCount")
        public var failedCount: Int32?
        @Named("UnreportedNotApplicableCount")
        public var unreportedNotApplicableCount: Int32?
        @Named("NotApplicableCount")
        public var notApplicableCount: Int32?
        @Named("AvailableSecurityUpdateCount")
        public var availableSecurityUpdateCount: Int32?
        @Named("LastNoRebootInstallOperationTime")
        public var lastNoRebootInstallOperationTime: Double?
        @Named("RebootOption")
        public var rebootOption: Amazon.SSM.InstancePatchState.RebootOption?
        @Named("CriticalNonCompliantCount")
        public var criticalNonCompliantCount: Int32?
        @Named("SecurityNonCompliantCount")
        public var securityNonCompliantCount: Int32?
        @Named("OtherNonCompliantCount")
        public var otherNonCompliantCount: Int32?

        public init(
            instanceId: String,
            patchGroup: String,
            baselineId: String,
            operationStartTime: Double,
            operationEndTime: Double,
            operation: Amazon.SSM.InstancePatchState.Operation,
            snapshotId: String? = nil,
            installOverrideList: String? = nil,
            ownerInformation: String? = nil,
            installedCount: Int32? = nil,
            installedOtherCount: Int32? = nil,
            installedPendingRebootCount: Int32? = nil,
            installedRejectedCount: Int32? = nil,
            missingCount: Int32? = nil,
            failedCount: Int32? = nil,
            unreportedNotApplicableCount: Int32? = nil,
            notApplicableCount: Int32? = nil,
            availableSecurityUpdateCount: Int32? = nil,
            lastNoRebootInstallOperationTime: Double? = nil,
            rebootOption: Amazon.SSM.InstancePatchState.RebootOption? = nil,
            criticalNonCompliantCount: Int32? = nil,
            securityNonCompliantCount: Int32? = nil,
            otherNonCompliantCount: Int32? = nil
        ) {
            self.instanceId = instanceId
            self.patchGroup = patchGroup
            self.baselineId = baselineId
            self.operationStartTime = operationStartTime
            self.operationEndTime = operationEndTime
            self.operation = operation
            self.snapshotId = snapshotId
            self.installOverrideList = installOverrideList
            self.ownerInformation = ownerInformation
            self.installedCount = installedCount
            self.installedOtherCount = installedOtherCount
            self.installedPendingRebootCount = installedPendingRebootCount
            self.installedRejectedCount = installedRejectedCount
            self.missingCount = missingCount
            self.failedCount = failedCount
            self.unreportedNotApplicableCount = unreportedNotApplicableCount
            self.notApplicableCount = notApplicableCount
            self.availableSecurityUpdateCount = availableSecurityUpdateCount
            self.lastNoRebootInstallOperationTime = lastNoRebootInstallOperationTime
            self.rebootOption = rebootOption
            self.criticalNonCompliantCount = criticalNonCompliantCount
            self.securityNonCompliantCount = securityNonCompliantCount
            self.otherNonCompliantCount = otherNonCompliantCount
        }
    }
}

extension Amazon.SSM.InstancePatchState.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Scan": .scan
            case "Install": .install
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scan: "Scan"
        case .install: "Install"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.InstancePatchState.RebootOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RebootIfNeeded": .rebootIfNeeded
            case "NoReboot": .noReboot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rebootIfNeeded: "RebootIfNeeded"
        case .noReboot: "NoReboot"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.InstancePatchState {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scan
        case install
        case other(String)
    }
}

extension Amazon.SSM.InstancePatchState {
    public enum RebootOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rebootIfNeeded
        case noReboot
        case other(String)
    }
}

extension Amazon.SSM.InstancePatchState: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "instanceId": instanceId as Any,
                "patchGroup": patchGroup as Any,
                "baselineId": baselineId as Any,
                "operationStartTime": operationStartTime as Any,
                "operationEndTime": operationEndTime as Any,
                "operation": operation as Any,
                "snapshotId": snapshotId as Any,
                "installOverrideList": installOverrideList as Any,
                "ownerInformation": ownerInformation.map { _ in "hidden" } as Any,
                "installedCount": installedCount as Any,
                "installedOtherCount": installedOtherCount as Any,
                "installedPendingRebootCount": installedPendingRebootCount as Any,
                "installedRejectedCount": installedRejectedCount as Any,
                "missingCount": missingCount as Any,
                "failedCount": failedCount as Any,
                "unreportedNotApplicableCount": unreportedNotApplicableCount as Any,
                "notApplicableCount": notApplicableCount as Any,
                "availableSecurityUpdateCount": availableSecurityUpdateCount as Any,
                "lastNoRebootInstallOperationTime": lastNoRebootInstallOperationTime as Any,
                "rebootOption": rebootOption as Any,
                "criticalNonCompliantCount": criticalNonCompliantCount as Any,
                "securityNonCompliantCount": securityNonCompliantCount as Any,
                "otherNonCompliantCount": otherNonCompliantCount as Any,
            ],
            displayStyle: .struct
        )
    }
}
