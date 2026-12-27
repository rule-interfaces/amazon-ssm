import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociationVersionInfo: Hashable, Sendable, JSON.Coded {
        @Named("AssociationId")
        public var associationId: String?
        @Named("AssociationVersion")
        public var associationVersion: String?
        @Named("CreatedDate")
        public var createdDate: Double?
        @Named("Name")
        public var name: String?
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("Parameters")
        public var parameters: [String: [String]]?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("ScheduleExpression")
        public var scheduleExpression: String?
        @Named("OutputLocation")
        public var outputLocation: Amazon.SSM.InstanceAssociationOutputLocation?
        @Named("AssociationName")
        public var associationName: String?
        @Named("MaxErrors")
        public var maxErrors: String?
        @Named("MaxConcurrency")
        public var maxConcurrency: String?
        @Named("ComplianceSeverity")
        public var complianceSeverity: Amazon.SSM.AssociationVersionInfo.ComplianceSeverity?
        @Named("SyncCompliance")
        public var syncCompliance: Amazon.SSM.AssociationVersionInfo.SyncCompliance?
        @Named("ApplyOnlyAtCronInterval")
        public var applyOnlyAtCronInterval: Bool?
        @Named("CalendarNames")
        public var calendarNames: [String]?
        @Named("TargetLocations")
        public var targetLocations: [Amazon.SSM.TargetLocation]?
        @Named("ScheduleOffset")
        public var scheduleOffset: Int32?
        @Named("Duration")
        public var duration: Int32?
        @Named("TargetMaps")
        public var targetMaps: [[String: [String]]]?
        @Named("AssociationDispatchAssumeRole")
        public var associationDispatchAssumeRole: String?

        public init(
            associationId: String? = nil,
            associationVersion: String? = nil,
            createdDate: Double? = nil,
            name: String? = nil,
            documentVersion: String? = nil,
            parameters: [String: [String]]? = nil,
            targets: [Amazon.SSM.Target]? = nil,
            scheduleExpression: String? = nil,
            outputLocation: Amazon.SSM.InstanceAssociationOutputLocation? = nil,
            associationName: String? = nil,
            maxErrors: String? = nil,
            maxConcurrency: String? = nil,
            complianceSeverity: Amazon.SSM.AssociationVersionInfo.ComplianceSeverity? = nil,
            syncCompliance: Amazon.SSM.AssociationVersionInfo.SyncCompliance? = nil,
            applyOnlyAtCronInterval: Bool? = nil,
            calendarNames: [String]? = nil,
            targetLocations: [Amazon.SSM.TargetLocation]? = nil,
            scheduleOffset: Int32? = nil,
            duration: Int32? = nil,
            targetMaps: [[String: [String]]]? = nil,
            associationDispatchAssumeRole: String? = nil
        ) {
            self.associationId = associationId
            self.associationVersion = associationVersion
            self.createdDate = createdDate
            self.name = name
            self.documentVersion = documentVersion
            self.parameters = parameters
            self.targets = targets
            self.scheduleExpression = scheduleExpression
            self.outputLocation = outputLocation
            self.associationName = associationName
            self.maxErrors = maxErrors
            self.maxConcurrency = maxConcurrency
            self.complianceSeverity = complianceSeverity
            self.syncCompliance = syncCompliance
            self.applyOnlyAtCronInterval = applyOnlyAtCronInterval
            self.calendarNames = calendarNames
            self.targetLocations = targetLocations
            self.scheduleOffset = scheduleOffset
            self.duration = duration
            self.targetMaps = targetMaps
            self.associationDispatchAssumeRole = associationDispatchAssumeRole
        }
    }
}

extension Amazon.SSM.AssociationVersionInfo.ComplianceSeverity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CRITICAL": .critical
            case "HIGH": .high
            case "MEDIUM": .medium
            case "LOW": .low
            case "UNSPECIFIED": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "CRITICAL"
        case .high: "HIGH"
        case .medium: "MEDIUM"
        case .low: "LOW"
        case .unspecified: "UNSPECIFIED"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.AssociationVersionInfo.SyncCompliance {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.AssociationVersionInfo {
    public enum ComplianceSeverity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case unspecified
        case other(String)
    }
}

extension Amazon.SSM.AssociationVersionInfo {
    public enum SyncCompliance: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}

extension Amazon.SSM.AssociationVersionInfo: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "associationId": associationId as Any,
                "associationVersion": associationVersion as Any,
                "createdDate": createdDate as Any,
                "name": name as Any,
                "documentVersion": documentVersion as Any,
                "parameters": parameters.map { _ in "hidden" } as Any,
                "targets": targets as Any,
                "scheduleExpression": scheduleExpression as Any,
                "outputLocation": outputLocation as Any,
                "associationName": associationName as Any,
                "maxErrors": maxErrors as Any,
                "maxConcurrency": maxConcurrency as Any,
                "complianceSeverity": complianceSeverity as Any,
                "syncCompliance": syncCompliance as Any,
                "applyOnlyAtCronInterval": applyOnlyAtCronInterval as Any,
                "calendarNames": calendarNames as Any,
                "targetLocations": targetLocations as Any,
                "scheduleOffset": scheduleOffset as Any,
                "duration": duration as Any,
                "targetMaps": targetMaps as Any,
                "associationDispatchAssumeRole": associationDispatchAssumeRole as Any,
            ],
            displayStyle: .struct
        )
    }
}
