import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsItemFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: Amazon.SSM.OpsItemFilter.Key
        @Named("Values")
        public var values: [String]
        @Named("Operator")
        public var `operator`: Amazon.SSM.OpsItemFilter.Operator

        public init(key: Amazon.SSM.OpsItemFilter.Key, values: [String], operator: Amazon.SSM.OpsItemFilter.Operator) {
            self.key = key
            self.values = values
            self.`operator` = `operator`
        }
    }
}

extension Amazon.SSM.OpsItemFilter.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Status": .status
            case "CreatedBy": .createdBy
            case "Source": .source
            case "Priority": .priority
            case "Title": .title
            case "OpsItemId": .opsItemId
            case "CreatedTime": .createdTime
            case "LastModifiedTime": .lastModifiedTime
            case "ActualStartTime": .actualStartTime
            case "ActualEndTime": .actualEndTime
            case "PlannedStartTime": .plannedStartTime
            case "PlannedEndTime": .plannedEndTime
            case "OperationalData": .operationalData
            case "OperationalDataKey": .operationalDataKey
            case "OperationalDataValue": .operationalDataValue
            case "ResourceId": .resourceId
            case "AutomationId": .automationId
            case "Category": .category
            case "Severity": .severity
            case "OpsItemType": .opsItemType
            case "AccessRequestByRequesterArn": .accessRequestByRequesterArn
            case "AccessRequestByRequesterId": .accessRequestByRequesterId
            case "AccessRequestByApproverArn": .accessRequestByApproverArn
            case "AccessRequestByApproverId": .accessRequestByApproverId
            case "AccessRequestBySourceAccountId": .accessRequestBySourceAccountId
            case "AccessRequestBySourceOpsItemId": .accessRequestBySourceOpsItemId
            case "AccessRequestBySourceRegion": .accessRequestBySourceRegion
            case "AccessRequestByIsReplica": .accessRequestByIsReplica
            case "AccessRequestByTargetResourceId": .accessRequestByTargetResourceId
            case "ChangeRequestByRequesterArn": .changeRequestByRequesterArn
            case "ChangeRequestByRequesterName": .changeRequestByRequesterName
            case "ChangeRequestByApproverArn": .changeRequestByApproverArn
            case "ChangeRequestByApproverName": .changeRequestByApproverName
            case "ChangeRequestByTemplate": .changeRequestByTemplate
            case "ChangeRequestByTargetsResourceGroup": .changeRequestByTargetsResourceGroup
            case "InsightByType": .insightByType
            case "AccountId": .accountId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .status: "Status"
        case .createdBy: "CreatedBy"
        case .source: "Source"
        case .priority: "Priority"
        case .title: "Title"
        case .opsItemId: "OpsItemId"
        case .createdTime: "CreatedTime"
        case .lastModifiedTime: "LastModifiedTime"
        case .actualStartTime: "ActualStartTime"
        case .actualEndTime: "ActualEndTime"
        case .plannedStartTime: "PlannedStartTime"
        case .plannedEndTime: "PlannedEndTime"
        case .operationalData: "OperationalData"
        case .operationalDataKey: "OperationalDataKey"
        case .operationalDataValue: "OperationalDataValue"
        case .resourceId: "ResourceId"
        case .automationId: "AutomationId"
        case .category: "Category"
        case .severity: "Severity"
        case .opsItemType: "OpsItemType"
        case .accessRequestByRequesterArn: "AccessRequestByRequesterArn"
        case .accessRequestByRequesterId: "AccessRequestByRequesterId"
        case .accessRequestByApproverArn: "AccessRequestByApproverArn"
        case .accessRequestByApproverId: "AccessRequestByApproverId"
        case .accessRequestBySourceAccountId: "AccessRequestBySourceAccountId"
        case .accessRequestBySourceOpsItemId: "AccessRequestBySourceOpsItemId"
        case .accessRequestBySourceRegion: "AccessRequestBySourceRegion"
        case .accessRequestByIsReplica: "AccessRequestByIsReplica"
        case .accessRequestByTargetResourceId: "AccessRequestByTargetResourceId"
        case .changeRequestByRequesterArn: "ChangeRequestByRequesterArn"
        case .changeRequestByRequesterName: "ChangeRequestByRequesterName"
        case .changeRequestByApproverArn: "ChangeRequestByApproverArn"
        case .changeRequestByApproverName: "ChangeRequestByApproverName"
        case .changeRequestByTemplate: "ChangeRequestByTemplate"
        case .changeRequestByTargetsResourceGroup: "ChangeRequestByTargetsResourceGroup"
        case .insightByType: "InsightByType"
        case .accountId: "AccountId"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.OpsItemFilter.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Equal": .equal
            case "Contains": .contains
            case "GreaterThan": .greaterThan
            case "LessThan": .lessThan
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equal: "Equal"
        case .contains: "Contains"
        case .greaterThan: "GreaterThan"
        case .lessThan: "LessThan"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.OpsItemFilter {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case status
        case createdBy
        case source
        case priority
        case title
        case opsItemId
        case createdTime
        case lastModifiedTime
        case actualStartTime
        case actualEndTime
        case plannedStartTime
        case plannedEndTime
        case operationalData
        case operationalDataKey
        case operationalDataValue
        case resourceId
        case automationId
        case category
        case severity
        case opsItemType
        case accessRequestByRequesterArn
        case accessRequestByRequesterId
        case accessRequestByApproverArn
        case accessRequestByApproverId
        case accessRequestBySourceAccountId
        case accessRequestBySourceOpsItemId
        case accessRequestBySourceRegion
        case accessRequestByIsReplica
        case accessRequestByTargetResourceId
        case changeRequestByRequesterArn
        case changeRequestByRequesterName
        case changeRequestByApproverArn
        case changeRequestByApproverName
        case changeRequestByTemplate
        case changeRequestByTargetsResourceGroup
        case insightByType
        case accountId
        case other(String)
    }
}

extension Amazon.SSM.OpsItemFilter {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equal
        case contains
        case greaterThan
        case lessThan
        case other(String)
    }
}
