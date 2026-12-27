import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentDescription: Hashable, Sendable, JSON.Coded {
        @Named("Sha1")
        public var sha1: String?
        @Named("Hash")
        public var hash: String?
        @Named("HashType")
        public var hashType: Amazon.SSM.DocumentDescription.HashType?
        @Named("Name")
        public var name: String?
        @Named("DisplayName")
        public var displayName: String?
        @Named("VersionName")
        public var versionName: String?
        @Named("Owner")
        public var owner: String?
        @Named("CreatedDate")
        public var createdDate: Double?
        @Named("Status")
        public var status: Amazon.SSM.DocumentDescription.Status?
        @Named("StatusInformation")
        public var statusInformation: String?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("Description")
        public var description: String?
        @Named("Parameters")
        public var parameters: [Amazon.SSM.DocumentParameter]?
        @Named("PlatformTypes")
        public var platformTypes: [Amazon.SSM.DocumentDescription.PlatformTypes]?
        @Named("DocumentType")
        public var documentType: Amazon.SSM.DocumentDescription.DocumentType?
        @Named("SchemaVersion")
        public var schemaVersion: String?
        @Named("LatestVersion")
        public var latestVersion: String?
        @Named("DefaultVersion")
        public var defaultVersion: String?
        @Named("DocumentFormat")
        public var documentFormat: Amazon.SSM.DocumentDescription.DocumentFormat?
        @Named("TargetType")
        public var targetType: String?
        @Named("Tags")
        public var tags: [Amazon.SSM.Tag]?
        @Named("AttachmentsInformation")
        public var attachmentsInformation: [Amazon.SSM.AttachmentInformation]?
        @Named("Requires")
        public var requires: [Amazon.SSM.DocumentRequires]?
        @Named("Author")
        public var author: String?
        @Named("ReviewInformation")
        public var reviewInformation: [Amazon.SSM.ReviewInformation]?
        @Named("ApprovedVersion")
        public var approvedVersion: String?
        @Named("PendingReviewVersion")
        public var pendingReviewVersion: String?
        @Named("ReviewStatus")
        public var reviewStatus: Amazon.SSM.DocumentDescription.ReviewStatus?
        @Named("Category")
        public var category: [String]?
        @Named("CategoryEnum")
        public var categoryEnum: [String]?
        @Named("CloudProviders")
        public var cloudProviders: [Amazon.SSM.DocumentDescription.CloudProviders]?

        public init(
            sha1: String? = nil,
            hash: String? = nil,
            hashType: Amazon.SSM.DocumentDescription.HashType? = nil,
            name: String? = nil,
            displayName: String? = nil,
            versionName: String? = nil,
            owner: String? = nil,
            createdDate: Double? = nil,
            status: Amazon.SSM.DocumentDescription.Status? = nil,
            statusInformation: String? = nil,
            documentVersion: String? = nil,
            description: String? = nil,
            parameters: [Amazon.SSM.DocumentParameter]? = nil,
            platformTypes: [Amazon.SSM.DocumentDescription.PlatformTypes]? = nil,
            documentType: Amazon.SSM.DocumentDescription.DocumentType? = nil,
            schemaVersion: String? = nil,
            latestVersion: String? = nil,
            defaultVersion: String? = nil,
            documentFormat: Amazon.SSM.DocumentDescription.DocumentFormat? = nil,
            targetType: String? = nil,
            tags: [Amazon.SSM.Tag]? = nil,
            attachmentsInformation: [Amazon.SSM.AttachmentInformation]? = nil,
            requires: [Amazon.SSM.DocumentRequires]? = nil,
            author: String? = nil,
            reviewInformation: [Amazon.SSM.ReviewInformation]? = nil,
            approvedVersion: String? = nil,
            pendingReviewVersion: String? = nil,
            reviewStatus: Amazon.SSM.DocumentDescription.ReviewStatus? = nil,
            category: [String]? = nil,
            categoryEnum: [String]? = nil,
            cloudProviders: [Amazon.SSM.DocumentDescription.CloudProviders]? = nil
        ) {
            self.sha1 = sha1
            self.hash = hash
            self.hashType = hashType
            self.name = name
            self.displayName = displayName
            self.versionName = versionName
            self.owner = owner
            self.createdDate = createdDate
            self.status = status
            self.statusInformation = statusInformation
            self.documentVersion = documentVersion
            self.description = description
            self.parameters = parameters
            self.platformTypes = platformTypes
            self.documentType = documentType
            self.schemaVersion = schemaVersion
            self.latestVersion = latestVersion
            self.defaultVersion = defaultVersion
            self.documentFormat = documentFormat
            self.targetType = targetType
            self.tags = tags
            self.attachmentsInformation = attachmentsInformation
            self.requires = requires
            self.author = author
            self.reviewInformation = reviewInformation
            self.approvedVersion = approvedVersion
            self.pendingReviewVersion = pendingReviewVersion
            self.reviewStatus = reviewStatus
            self.category = category
            self.categoryEnum = categoryEnum
            self.cloudProviders = cloudProviders
        }
    }
}

extension Amazon.SSM.DocumentDescription.HashType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Sha256": .sha256
            case "Sha1": .sha1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sha256: "Sha256"
        case .sha1: "Sha1"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.DocumentDescription.Status {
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

extension Amazon.SSM.DocumentDescription.PlatformTypes {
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

extension Amazon.SSM.DocumentDescription.DocumentType {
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

extension Amazon.SSM.DocumentDescription.DocumentFormat {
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

extension Amazon.SSM.DocumentDescription.ReviewStatus {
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

extension Amazon.SSM.DocumentDescription.CloudProviders {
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

extension Amazon.SSM.DocumentDescription {
    public enum HashType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sha256
        case sha1
        case other(String)
    }
}

extension Amazon.SSM.DocumentDescription {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case active
        case updating
        case deleting
        case failed
        case other(String)
    }
}

extension Amazon.SSM.DocumentDescription {
    public enum PlatformTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case linux
        case macOs
        case other(String)
    }
}

extension Amazon.SSM.DocumentDescription {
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

extension Amazon.SSM.DocumentDescription {
    public enum DocumentFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yaml
        case json
        case text
        case other(String)
    }
}

extension Amazon.SSM.DocumentDescription {
    public enum ReviewStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case notReviewed
        case pending
        case rejected
        case other(String)
    }
}

extension Amazon.SSM.DocumentDescription {
    public enum CloudProviders: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case azure
        case gcp
        case other(String)
    }
}
