import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutParameterResult: Hashable, Sendable, JSON.Coded {
        @Named("Version")
        public var version: Int64?
        @Named("Tier")
        public var tier: Amazon.SSM.PutParameterResult.Tier?

        public init(version: Int64? = nil, tier: Amazon.SSM.PutParameterResult.Tier? = nil) {
            self.version = version
            self.tier = tier
        }
    }
}

extension Amazon.SSM.PutParameterResult.Tier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Standard": .standard
            case "Advanced": .advanced
            case "Intelligent-Tiering": .intelligentTiering
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "Standard"
        case .advanced: "Advanced"
        case .intelligentTiering: "Intelligent-Tiering"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.PutParameterResult {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case advanced
        case intelligentTiering
        case other(String)
    }
}
