import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationExecutionFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: Amazon.SSM.AutomationExecutionFilter.Key
        @Named("Values")
        public var values: [String]

        public init(key: Amazon.SSM.AutomationExecutionFilter.Key, values: [String]) {
            self.key = key
            self.values = values
        }
    }
}

extension Amazon.SSM.AutomationExecutionFilter.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DocumentNamePrefix": .documentNamePrefix
            case "ExecutionStatus": .executionStatus
            case "ExecutionId": .executionId
            case "ParentExecutionId": .parentExecutionId
            case "CurrentAction": .currentAction
            case "StartTimeBefore": .startTimeBefore
            case "StartTimeAfter": .startTimeAfter
            case "AutomationType": .automationType
            case "TagKey": .tagKey
            case "TargetResourceGroup": .targetResourceGroup
            case "AutomationSubtype": .automationSubtype
            case "OpsItemId": .opsItemId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .documentNamePrefix: "DocumentNamePrefix"
        case .executionStatus: "ExecutionStatus"
        case .executionId: "ExecutionId"
        case .parentExecutionId: "ParentExecutionId"
        case .currentAction: "CurrentAction"
        case .startTimeBefore: "StartTimeBefore"
        case .startTimeAfter: "StartTimeAfter"
        case .automationType: "AutomationType"
        case .tagKey: "TagKey"
        case .targetResourceGroup: "TargetResourceGroup"
        case .automationSubtype: "AutomationSubtype"
        case .opsItemId: "OpsItemId"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.AutomationExecutionFilter {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case documentNamePrefix
        case executionStatus
        case executionId
        case parentExecutionId
        case currentAction
        case startTimeBefore
        case startTimeAfter
        case automationType
        case tagKey
        case targetResourceGroup
        case automationSubtype
        case opsItemId
        case other(String)
    }
}
