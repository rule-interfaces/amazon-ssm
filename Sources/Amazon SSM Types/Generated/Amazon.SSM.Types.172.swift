import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepExecution: Hashable, Sendable, JSON.Coded {
        @Named("StepName")
        public var stepName: String?
        @Named("Action")
        public var action: String?
        @Named("TimeoutSeconds")
        public var timeoutSeconds: Int64?
        @Named("OnFailure")
        public var onFailure: String?
        @Named("MaxAttempts")
        public var maxAttempts: Int32?
        @Named("ExecutionStartTime")
        public var executionStartTime: Double?
        @Named("ExecutionEndTime")
        public var executionEndTime: Double?
        @Named("StepStatus")
        public var stepStatus: Amazon.SSM.StepExecution.StepStatus?
        @Named("ResponseCode")
        public var responseCode: String?
        @Named("Inputs")
        public var inputs: [String: String]?
        @Named("Outputs")
        public var outputs: [String: [String]]?
        @Named("Response")
        public var response: String?
        @Named("FailureMessage")
        public var failureMessage: String?
        @Named("WarningMessage")
        public var warningMessage: String?
        @Named("FailureDetails")
        public var failureDetails: Amazon.SSM.FailureDetails?
        @Named("StepExecutionId")
        public var stepExecutionId: String?
        @Named("OverriddenParameters")
        public var overriddenParameters: [String: [String]]?
        @Named("IsEnd")
        public var isEnd: Bool?
        @Named("NextStep")
        public var nextStep: String?
        @Named("IsCritical")
        public var isCritical: Bool?
        @Named("ValidNextSteps")
        public var validNextSteps: [String]?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("TargetLocation")
        public var targetLocation: Amazon.SSM.TargetLocation?
        @Named("TriggeredAlarms")
        public var triggeredAlarms: [Amazon.SSM.AlarmStateInformation]?
        @Named("ParentStepDetails")
        public var parentStepDetails: Amazon.SSM.ParentStepDetails?

        public init(
            stepName: String? = nil,
            action: String? = nil,
            timeoutSeconds: Int64? = nil,
            onFailure: String? = nil,
            maxAttempts: Int32? = nil,
            executionStartTime: Double? = nil,
            executionEndTime: Double? = nil,
            stepStatus: Amazon.SSM.StepExecution.StepStatus? = nil,
            responseCode: String? = nil,
            inputs: [String: String]? = nil,
            outputs: [String: [String]]? = nil,
            response: String? = nil,
            failureMessage: String? = nil,
            warningMessage: String? = nil,
            failureDetails: Amazon.SSM.FailureDetails? = nil,
            stepExecutionId: String? = nil,
            overriddenParameters: [String: [String]]? = nil,
            isEnd: Bool? = nil,
            nextStep: String? = nil,
            isCritical: Bool? = nil,
            validNextSteps: [String]? = nil,
            targets: [Amazon.SSM.Target]? = nil,
            targetLocation: Amazon.SSM.TargetLocation? = nil,
            triggeredAlarms: [Amazon.SSM.AlarmStateInformation]? = nil,
            parentStepDetails: Amazon.SSM.ParentStepDetails? = nil
        ) {
            self.stepName = stepName
            self.action = action
            self.timeoutSeconds = timeoutSeconds
            self.onFailure = onFailure
            self.maxAttempts = maxAttempts
            self.executionStartTime = executionStartTime
            self.executionEndTime = executionEndTime
            self.stepStatus = stepStatus
            self.responseCode = responseCode
            self.inputs = inputs
            self.outputs = outputs
            self.response = response
            self.failureMessage = failureMessage
            self.warningMessage = warningMessage
            self.failureDetails = failureDetails
            self.stepExecutionId = stepExecutionId
            self.overriddenParameters = overriddenParameters
            self.isEnd = isEnd
            self.nextStep = nextStep
            self.isCritical = isCritical
            self.validNextSteps = validNextSteps
            self.targets = targets
            self.targetLocation = targetLocation
            self.triggeredAlarms = triggeredAlarms
            self.parentStepDetails = parentStepDetails
        }
    }
}

extension Amazon.SSM.StepExecution.StepStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "InProgress": .inProgress
            case "Waiting": .waiting
            case "Success": .success
            case "TimedOut": .timedOut
            case "Cancelling": .cancelling
            case "Cancelled": .cancelled
            case "Failed": .failed
            case "PendingApproval": .pendingApproval
            case "Approved": .approved
            case "Rejected": .rejected
            case "Scheduled": .scheduled
            case "RunbookInProgress": .runbookInProgress
            case "PendingChangeCalendarOverride": .pendingChangeCalendarOverride
            case "ChangeCalendarOverrideApproved": .changeCalendarOverrideApproved
            case "ChangeCalendarOverrideRejected": .changeCalendarOverrideRejected
            case "CompletedWithSuccess": .completedWithSuccess
            case "CompletedWithFailure": .completedWithFailure
            case "Exited": .exited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .inProgress: "InProgress"
        case .waiting: "Waiting"
        case .success: "Success"
        case .timedOut: "TimedOut"
        case .cancelling: "Cancelling"
        case .cancelled: "Cancelled"
        case .failed: "Failed"
        case .pendingApproval: "PendingApproval"
        case .approved: "Approved"
        case .rejected: "Rejected"
        case .scheduled: "Scheduled"
        case .runbookInProgress: "RunbookInProgress"
        case .pendingChangeCalendarOverride: "PendingChangeCalendarOverride"
        case .changeCalendarOverrideApproved: "ChangeCalendarOverrideApproved"
        case .changeCalendarOverrideRejected: "ChangeCalendarOverrideRejected"
        case .completedWithSuccess: "CompletedWithSuccess"
        case .completedWithFailure: "CompletedWithFailure"
        case .exited: "Exited"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.StepExecution {
    public enum StepStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case waiting
        case success
        case timedOut
        case cancelling
        case cancelled
        case failed
        case pendingApproval
        case approved
        case rejected
        case scheduled
        case runbookInProgress
        case pendingChangeCalendarOverride
        case changeCalendarOverrideApproved
        case changeCalendarOverrideRejected
        case completedWithSuccess
        case completedWithFailure
        case exited
        case other(String)
    }
}
