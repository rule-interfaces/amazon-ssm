import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociationStatus: Hashable, Sendable, JSON.Coded {
        @Named("Date")
        public var date: Double
        @Named("Name")
        public var name: Amazon.SSM.AssociationStatus.Name
        @Named("Message")
        public var message: String
        @Named("AdditionalInfo")
        public var additionalInfo: String?

        public init(date: Double, name: Amazon.SSM.AssociationStatus.Name, message: String, additionalInfo: String? = nil) {
            self.date = date
            self.name = name
            self.message = message
            self.additionalInfo = additionalInfo
        }
    }
}

extension Amazon.SSM.AssociationStatus.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "Success": .success
            case "Failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .success: "Success"
        case .failed: "Failed"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.AssociationStatus {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case other(String)
    }
}
