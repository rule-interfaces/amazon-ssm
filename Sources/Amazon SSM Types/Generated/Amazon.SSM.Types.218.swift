import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentVersionInfo: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("DisplayName")
        public var displayName: String?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("VersionName")
        public var versionName: String?
        @Named("CreatedDate")
        public var createdDate: Double?
        @Named("IsDefaultVersion")
        public var isDefaultVersion: Bool?
        @Named("DocumentFormat")
        public var documentFormat: Amazon.SSM.DocumentVersionInfo.DocumentFormat?
        @Named("Status")
        public var status: Amazon.SSM.DocumentVersionInfo.Status?
        @Named("StatusInformation")
        public var statusInformation: String?
        @Named("ReviewStatus")
        public var reviewStatus: Amazon.SSM.DocumentVersionInfo.ReviewStatus?
        @Named("CloudProviders")
        public var cloudProviders: [Amazon.SSM.DocumentVersionInfo.CloudProviders]?

        public init(
            name: String? = nil,
            displayName: String? = nil,
            documentVersion: String? = nil,
            versionName: String? = nil,
            createdDate: Double? = nil,
            isDefaultVersion: Bool? = nil,
            documentFormat: Amazon.SSM.DocumentVersionInfo.DocumentFormat? = nil,
            status: Amazon.SSM.DocumentVersionInfo.Status? = nil,
            statusInformation: String? = nil,
            reviewStatus: Amazon.SSM.DocumentVersionInfo.ReviewStatus? = nil,
            cloudProviders: [Amazon.SSM.DocumentVersionInfo.CloudProviders]? = nil
        ) {
            self.name = name
            self.displayName = displayName
            self.documentVersion = documentVersion
            self.versionName = versionName
            self.createdDate = createdDate
            self.isDefaultVersion = isDefaultVersion
            self.documentFormat = documentFormat
            self.status = status
            self.statusInformation = statusInformation
            self.reviewStatus = reviewStatus
            self.cloudProviders = cloudProviders
        }
    }
}

extension Amazon.SSM.DocumentVersionInfo.DocumentFormat {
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

extension Amazon.SSM.DocumentVersionInfo.Status {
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

extension Amazon.SSM.DocumentVersionInfo.ReviewStatus {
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

extension Amazon.SSM.DocumentVersionInfo.CloudProviders {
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

extension Amazon.SSM.DocumentVersionInfo {
    public enum DocumentFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yaml
        case json
        case text
        case other(String)
    }
}

extension Amazon.SSM.DocumentVersionInfo {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case active
        case updating
        case deleting
        case failed
        case other(String)
    }
}

extension Amazon.SSM.DocumentVersionInfo {
    public enum ReviewStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case notReviewed
        case pending
        case rejected
        case other(String)
    }
}

extension Amazon.SSM.DocumentVersionInfo {
    public enum CloudProviders: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case azure
        case gcp
        case other(String)
    }
}
