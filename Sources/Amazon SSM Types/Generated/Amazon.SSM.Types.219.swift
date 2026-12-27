import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("CreatedDate")
        public var createdDate: Double?
        @Named("DisplayName")
        public var displayName: String?
        @Named("Owner")
        public var owner: String?
        @Named("VersionName")
        public var versionName: String?
        @Named("PlatformTypes")
        public var platformTypes: [Amazon.SSM.DocumentIdentifier.PlatformTypes]?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("DocumentType")
        public var documentType: Amazon.SSM.DocumentIdentifier.DocumentType?
        @Named("SchemaVersion")
        public var schemaVersion: String?
        @Named("DocumentFormat")
        public var documentFormat: Amazon.SSM.DocumentIdentifier.DocumentFormat?
        @Named("TargetType")
        public var targetType: String?
        @Named("Tags")
        public var tags: [Amazon.SSM.Tag]?
        @Named("Requires")
        public var requires: [Amazon.SSM.DocumentRequires]?
        @Named("ReviewStatus")
        public var reviewStatus: Amazon.SSM.DocumentIdentifier.ReviewStatus?
        @Named("Author")
        public var author: String?
        @Named("CloudProviders")
        public var cloudProviders: [Amazon.SSM.DocumentIdentifier.CloudProviders]?

        public init(
            name: String? = nil,
            createdDate: Double? = nil,
            displayName: String? = nil,
            owner: String? = nil,
            versionName: String? = nil,
            platformTypes: [Amazon.SSM.DocumentIdentifier.PlatformTypes]? = nil,
            documentVersion: String? = nil,
            documentType: Amazon.SSM.DocumentIdentifier.DocumentType? = nil,
            schemaVersion: String? = nil,
            documentFormat: Amazon.SSM.DocumentIdentifier.DocumentFormat? = nil,
            targetType: String? = nil,
            tags: [Amazon.SSM.Tag]? = nil,
            requires: [Amazon.SSM.DocumentRequires]? = nil,
            reviewStatus: Amazon.SSM.DocumentIdentifier.ReviewStatus? = nil,
            author: String? = nil,
            cloudProviders: [Amazon.SSM.DocumentIdentifier.CloudProviders]? = nil
        ) {
            self.name = name
            self.createdDate = createdDate
            self.displayName = displayName
            self.owner = owner
            self.versionName = versionName
            self.platformTypes = platformTypes
            self.documentVersion = documentVersion
            self.documentType = documentType
            self.schemaVersion = schemaVersion
            self.documentFormat = documentFormat
            self.targetType = targetType
            self.tags = tags
            self.requires = requires
            self.reviewStatus = reviewStatus
            self.author = author
            self.cloudProviders = cloudProviders
        }
    }
}

extension Amazon.SSM.DocumentIdentifier.PlatformTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Windows": .windows
            case "Linux": .linux
            case "MacOS": .macOs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "Windows"
        case .linux: "Linux"
        case .macOs: "MacOS"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.DocumentIdentifier.DocumentType {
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

extension Amazon.SSM.DocumentIdentifier.DocumentFormat {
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

extension Amazon.SSM.DocumentIdentifier.ReviewStatus {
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

extension Amazon.SSM.DocumentIdentifier.CloudProviders {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWS": .aws
            case "Azure": .azure
            case "GCP": .gcp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "AWS"
        case .azure: "Azure"
        case .gcp: "GCP"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.DocumentIdentifier {
    public enum PlatformTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case linux
        case macOs
        case other(String)
    }
}

extension Amazon.SSM.DocumentIdentifier {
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

extension Amazon.SSM.DocumentIdentifier {
    public enum DocumentFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yaml
        case json
        case text
        case other(String)
    }
}

extension Amazon.SSM.DocumentIdentifier {
    public enum ReviewStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case notReviewed
        case pending
        case rejected
        case other(String)
    }
}

extension Amazon.SSM.DocumentIdentifier {
    public enum CloudProviders: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case azure
        case gcp
        case other(String)
    }
}
