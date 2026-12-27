import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepExecutionFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: Amazon.SSM.StepExecutionFilter.Key
        @Named("Values")
        public var values: [String]

        public init(key: Amazon.SSM.StepExecutionFilter.Key, values: [String]) {
            self.key = key
            self.values = values
        }
    }
}

extension Amazon.SSM.StepExecutionFilter.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "StartTimeBefore": .startTimeBefore
            case "StartTimeAfter": .startTimeAfter
            case "StepExecutionStatus": .stepExecutionStatus
            case "StepExecutionId": .stepExecutionId
            case "StepName": .stepName
            case "Action": .action
            case "ParentStepExecutionId": .parentStepExecutionId
            case "ParentStepIteration": .parentStepIteration
            case "ParentStepIteratorValue": .parentStepIteratorValue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .startTimeBefore: "StartTimeBefore"
        case .startTimeAfter: "StartTimeAfter"
        case .stepExecutionStatus: "StepExecutionStatus"
        case .stepExecutionId: "StepExecutionId"
        case .stepName: "StepName"
        case .action: "Action"
        case .parentStepExecutionId: "ParentStepExecutionId"
        case .parentStepIteration: "ParentStepIteration"
        case .parentStepIteratorValue: "ParentStepIteratorValue"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.StepExecutionFilter {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case startTimeBefore
        case startTimeAfter
        case stepExecutionStatus
        case stepExecutionId
        case stepName
        case action
        case parentStepExecutionId
        case parentStepIteration
        case parentStepIteratorValue
        case other(String)
    }
}
