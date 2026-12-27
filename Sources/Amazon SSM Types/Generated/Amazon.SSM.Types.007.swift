import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAssociationBatchRequestEntry: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("InstanceId")
        public var instanceId: String?
        @Named("Parameters")
        public var parameters: [String: [String]]?
        @Named("AutomationTargetParameterName")
        public var automationTargetParameterName: String?
        @Named("DocumentVersion")
        public var documentVersion: String?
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
        public var complianceSeverity: Amazon.SSM.CreateAssociationBatchRequestEntry.ComplianceSeverity?
        @Named("SyncCompliance")
        public var syncCompliance: Amazon.SSM.CreateAssociationBatchRequestEntry.SyncCompliance?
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
        @Named("AlarmConfiguration")
        public var alarmConfiguration: Amazon.SSM.AlarmConfiguration?

        public init(
            name: String,
            instanceId: String? = nil,
            parameters: [String: [String]]? = nil,
            automationTargetParameterName: String? = nil,
            documentVersion: String? = nil,
            targets: [Amazon.SSM.Target]? = nil,
            scheduleExpression: String? = nil,
            outputLocation: Amazon.SSM.InstanceAssociationOutputLocation? = nil,
            associationName: String? = nil,
            maxErrors: String? = nil,
            maxConcurrency: String? = nil,
            complianceSeverity: Amazon.SSM.CreateAssociationBatchRequestEntry.ComplianceSeverity? = nil,
            syncCompliance: Amazon.SSM.CreateAssociationBatchRequestEntry.SyncCompliance? = nil,
            applyOnlyAtCronInterval: Bool? = nil,
            calendarNames: [String]? = nil,
            targetLocations: [Amazon.SSM.TargetLocation]? = nil,
            scheduleOffset: Int32? = nil,
            duration: Int32? = nil,
            targetMaps: [[String: [String]]]? = nil,
            alarmConfiguration: Amazon.SSM.AlarmConfiguration? = nil
        ) {
            self.name = name
            self.instanceId = instanceId
            self.parameters = parameters
            self.automationTargetParameterName = automationTargetParameterName
            self.documentVersion = documentVersion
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
            self.alarmConfiguration = alarmConfiguration
        }
    }
}

extension Amazon.SSM.CreateAssociationBatchRequestEntry.ComplianceSeverity {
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

extension Amazon.SSM.CreateAssociationBatchRequestEntry.SyncCompliance {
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

extension Amazon.SSM.CreateAssociationBatchRequestEntry {
    public enum ComplianceSeverity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case unspecified
        case other(String)
    }
}

extension Amazon.SSM.CreateAssociationBatchRequestEntry {
    public enum SyncCompliance: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}

extension Amazon.SSM.CreateAssociationBatchRequestEntry: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "instanceId": instanceId as Any,
                "parameters": parameters.map { _ in "hidden" } as Any,
                "automationTargetParameterName": automationTargetParameterName as Any,
                "documentVersion": documentVersion as Any,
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
                "alarmConfiguration": alarmConfiguration as Any,
            ],
            displayStyle: .struct
        )
    }
}
