import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDocumentResult: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("CreatedDate")
        public var createdDate: Double?
        @Named("DisplayName")
        public var displayName: String?
        @Named("VersionName")
        public var versionName: String?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("Status")
        public var status: Amazon.SSM.GetDocumentResult.Status?
        @Named("StatusInformation")
        public var statusInformation: String?
        @Named("Content")
        public var content: String?
        @Named("DocumentType")
        public var documentType: Amazon.SSM.GetDocumentResult.DocumentType?
        @Named("DocumentFormat")
        public var documentFormat: Amazon.SSM.GetDocumentResult.DocumentFormat?
        @Named("Requires")
        public var requires: [Amazon.SSM.DocumentRequires]?
        @Named("AttachmentsContent")
        public var attachmentsContent: [Amazon.SSM.AttachmentContent]?
        @Named("ReviewStatus")
        public var reviewStatus: Amazon.SSM.GetDocumentResult.ReviewStatus?

        public init(
            name: String? = nil,
            createdDate: Double? = nil,
            displayName: String? = nil,
            versionName: String? = nil,
            documentVersion: String? = nil,
            status: Amazon.SSM.GetDocumentResult.Status? = nil,
            statusInformation: String? = nil,
            content: String? = nil,
            documentType: Amazon.SSM.GetDocumentResult.DocumentType? = nil,
            documentFormat: Amazon.SSM.GetDocumentResult.DocumentFormat? = nil,
            requires: [Amazon.SSM.DocumentRequires]? = nil,
            attachmentsContent: [Amazon.SSM.AttachmentContent]? = nil,
            reviewStatus: Amazon.SSM.GetDocumentResult.ReviewStatus? = nil
        ) {
            self.name = name
            self.createdDate = createdDate
            self.displayName = displayName
            self.versionName = versionName
            self.documentVersion = documentVersion
            self.status = status
            self.statusInformation = statusInformation
            self.content = content
            self.documentType = documentType
            self.documentFormat = documentFormat
            self.requires = requires
            self.attachmentsContent = attachmentsContent
            self.reviewStatus = reviewStatus
        }
    }
}

extension Amazon.SSM.GetDocumentResult.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Creating": .creating
            case "Active": .active
            case "Updating": .updating
            case "Deleting": .deleting
            case "Failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creating: "Creating"
        case .active: "Active"
        case .updating: "Updating"
        case .deleting: "Deleting"
        case .failed: "Failed"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.GetDocumentResult.DocumentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Command": .command
            case "Policy": .policy
            case "Automation": .automation
            case "Session": .session
            case "Package": .package
            case "ApplicationConfiguration": .applicationConfiguration
            case "ApplicationConfigurationSchema": .applicationConfigurationSchema
            case "DeploymentStrategy": .deploymentStrategy
            case "ChangeCalendar": .changeCalendar
            case "Automation.ChangeTemplate": .automationChangeTemplate
            case "ProblemAnalysis": .problemAnalysis
            case "ProblemAnalysisTemplate": .problemAnalysisTemplate
            case "CloudFormation": .cloudFormation
            case "ConformancePackTemplate": .conformancePackTemplate
            case "QuickSetup": .quickSetup
            case "ManualApprovalPolicy": .manualApprovalPolicy
            case "AutoApprovalPolicy": .autoApprovalPolicy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .command: "Command"
        case .policy: "Policy"
        case .automation: "Automation"
        case .session: "Session"
        case .package: "Package"
        case .applicationConfiguration: "ApplicationConfiguration"
        case .applicationConfigurationSchema: "ApplicationConfigurationSchema"
        case .deploymentStrategy: "DeploymentStrategy"
        case .changeCalendar: "ChangeCalendar"
        case .automationChangeTemplate: "Automation.ChangeTemplate"
        case .problemAnalysis: "ProblemAnalysis"
        case .problemAnalysisTemplate: "ProblemAnalysisTemplate"
        case .cloudFormation: "CloudFormation"
        case .conformancePackTemplate: "ConformancePackTemplate"
        case .quickSetup: "QuickSetup"
        case .manualApprovalPolicy: "ManualApprovalPolicy"
        case .autoApprovalPolicy: "AutoApprovalPolicy"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.GetDocumentResult.DocumentFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "YAML": .yaml
            case "JSON": .json
            case "TEXT": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .yaml: "YAML"
        case .json: "JSON"
        case .text: "TEXT"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.GetDocumentResult.ReviewStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "NOT_REVIEWED": .notReviewed
            case "PENDING": .pending
            case "REJECTED": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .notReviewed: "NOT_REVIEWED"
        case .pending: "PENDING"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.GetDocumentResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case active
        case updating
        case deleting
        case failed
        case other(String)
    }
}

extension Amazon.SSM.GetDocumentResult {
    public enum DocumentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case command
        case policy
        case automation
        case session
        case package
        case applicationConfiguration
        case applicationConfigurationSchema
        case deploymentStrategy
        case changeCalendar
        case automationChangeTemplate
        case problemAnalysis
        case problemAnalysisTemplate
        case cloudFormation
        case conformancePackTemplate
        case quickSetup
        case manualApprovalPolicy
        case autoApprovalPolicy
        case other(String)
    }
}

extension Amazon.SSM.GetDocumentResult {
    public enum DocumentFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yaml
        case json
        case text
        case other(String)
    }
}

extension Amazon.SSM.GetDocumentResult {
    public enum ReviewStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case notReviewed
        case pending
        case rejected
        case other(String)
    }
}
