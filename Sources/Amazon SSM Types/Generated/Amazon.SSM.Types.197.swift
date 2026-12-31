import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationExecution: Hashable, Sendable, JSON.Coded {
        @Named("AutomationExecutionId")
        public var automationExecutionId: String?
        @Named("DocumentName")
        public var documentName: String?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("ExecutionStartTime")
        public var executionStartTime: Double?
        @Named("ExecutionEndTime")
        public var executionEndTime: Double?
        @Named("AutomationExecutionStatus")
        public var automationExecutionStatus: Amazon.SSM.AutomationExecution.AutomationExecutionStatus?
        @Named("StepExecutions")
        public var stepExecutions: [Amazon.SSM.StepExecution]?
        @Named("StepExecutionsTruncated")
        public var stepExecutionsTruncated: Bool?
        @Named("Parameters")
        public var parameters: [String: [String]]?
        @Named("Outputs")
        public var outputs: [String: [String]]?
        @Named("FailureMessage")
        public var failureMessage: String?
        @Named("WarningMessage")
        public var warningMessage: String?
        @Named("Mode")
        public var mode: Amazon.SSM.AutomationExecution.Mode?
        @Named("ParentAutomationExecutionId")
        public var parentAutomationExecutionId: String?
        @Named("ExecutedBy")
        public var executedBy: String?
        @Named("CurrentStepName")
        public var currentStepName: String?
        @Named("CurrentAction")
        public var currentAction: String?
        @Named("TargetParameterName")
        public var targetParameterName: String?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("TargetMaps")
        public var targetMaps: [[String: [String]]]?
        @Named("ResolvedTargets")
        public var resolvedTargets: Amazon.SSM.ResolvedTargets?
        @Named("MaxConcurrency")
        public var maxConcurrency: String?
        @Named("MaxErrors")
        public var maxErrors: String?
        @Named("Target")
        public var target: String?
        @Named("TargetLocations")
        public var targetLocations: [Amazon.SSM.TargetLocation]?
        @Named("ProgressCounters")
        public var progressCounters: Amazon.SSM.ProgressCounters?
        @Named("AlarmConfiguration")
        public var alarmConfiguration: Amazon.SSM.AlarmConfiguration?
        @Named("TriggeredAlarms")
        public var triggeredAlarms: [Amazon.SSM.AlarmStateInformation]?
        @Named("TargetLocationsURL")
        public var targetLocationsUrl: String?
        @Named("AutomationSubtype")
        public var automationSubtype: Amazon.SSM.AutomationExecution.AutomationSubtype?
        @Named("ScheduledTime")
        public var scheduledTime: Double?
        @Named("Runbooks")
        public var runbooks: [Amazon.SSM.Runbook]?
        @Named("OpsItemId")
        public var opsItemId: String?
        @Named("AssociationId")
        public var associationId: String?
        @Named("ChangeRequestName")
        public var changeRequestName: String?
        @Named("Variables")
        public var variables: [String: [String]]?
        @Named("TargetsSummary")
        public var targetsSummary: Amazon.SSM.TargetsSummary?

        @inline(never)
        public init(
            automationExecutionId: String? = nil,
            documentName: String? = nil,
            documentVersion: String? = nil,
            executionStartTime: Double? = nil,
            executionEndTime: Double? = nil,
            automationExecutionStatus: Amazon.SSM.AutomationExecution.AutomationExecutionStatus? = nil,
            stepExecutions: [Amazon.SSM.StepExecution]? = nil,
            stepExecutionsTruncated: Bool? = nil,
            parameters: [String: [String]]? = nil,
            outputs: [String: [String]]? = nil,
            failureMessage: String? = nil,
            warningMessage: String? = nil,
            mode: Amazon.SSM.AutomationExecution.Mode? = nil,
            parentAutomationExecutionId: String? = nil,
            executedBy: String? = nil,
            currentStepName: String? = nil,
            currentAction: String? = nil,
            targetParameterName: String? = nil,
            targets: [Amazon.SSM.Target]? = nil,
            targetMaps: [[String: [String]]]? = nil,
            resolvedTargets: Amazon.SSM.ResolvedTargets? = nil,
            maxConcurrency: String? = nil,
            maxErrors: String? = nil,
            target: String? = nil,
            targetLocations: [Amazon.SSM.TargetLocation]? = nil,
            progressCounters: Amazon.SSM.ProgressCounters? = nil,
            alarmConfiguration: Amazon.SSM.AlarmConfiguration? = nil,
            triggeredAlarms: [Amazon.SSM.AlarmStateInformation]? = nil,
            targetLocationsUrl: String? = nil,
            automationSubtype: Amazon.SSM.AutomationExecution.AutomationSubtype? = nil,
            scheduledTime: Double? = nil,
            runbooks: [Amazon.SSM.Runbook]? = nil,
            opsItemId: String? = nil,
            associationId: String? = nil,
            changeRequestName: String? = nil,
            variables: [String: [String]]? = nil,
            targetsSummary: Amazon.SSM.TargetsSummary? = nil
        ) {
            self.automationExecutionId = automationExecutionId
            self.documentName = documentName
            self.documentVersion = documentVersion
            self.executionStartTime = executionStartTime
            self.executionEndTime = executionEndTime
            self.automationExecutionStatus = automationExecutionStatus
            self.stepExecutions = stepExecutions
            self.stepExecutionsTruncated = stepExecutionsTruncated
            self.parameters = parameters
            self.outputs = outputs
            self.failureMessage = failureMessage
            self.warningMessage = warningMessage
            self.mode = mode
            self.parentAutomationExecutionId = parentAutomationExecutionId
            self.executedBy = executedBy
            self.currentStepName = currentStepName
            self.currentAction = currentAction
            self.targetParameterName = targetParameterName
            self.targets = targets
            self.targetMaps = targetMaps
            self.resolvedTargets = resolvedTargets
            self.maxConcurrency = maxConcurrency
            self.maxErrors = maxErrors
            self.target = target
            self.targetLocations = targetLocations
            self.progressCounters = progressCounters
            self.alarmConfiguration = alarmConfiguration
            self.triggeredAlarms = triggeredAlarms
            self.targetLocationsUrl = targetLocationsUrl
            self.automationSubtype = automationSubtype
            self.scheduledTime = scheduledTime
            self.runbooks = runbooks
            self.opsItemId = opsItemId
            self.associationId = associationId
            self.changeRequestName = changeRequestName
            self.variables = variables
            self.targetsSummary = targetsSummary
        }
    }
}

extension Amazon.SSM.AutomationExecution.AutomationExecutionStatus {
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

extension Amazon.SSM.AutomationExecution.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Auto": .auto
            case "Interactive": .interactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "Auto"
        case .interactive: "Interactive"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.AutomationExecution.AutomationSubtype {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ChangeRequest": .changeRequest
            case "AccessRequest": .accessRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .changeRequest: "ChangeRequest"
        case .accessRequest: "AccessRequest"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.AutomationExecution {
    public enum AutomationExecutionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Amazon.SSM.AutomationExecution {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case interactive
        case other(String)
    }
}

extension Amazon.SSM.AutomationExecution {
    public enum AutomationSubtype: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case changeRequest
        case accessRequest
        case other(String)
    }
}
