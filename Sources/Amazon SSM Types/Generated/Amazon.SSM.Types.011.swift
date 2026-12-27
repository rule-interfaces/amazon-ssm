import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachmentsSource: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: Amazon.SSM.AttachmentsSource.Key?
        @Named("Values")
        public var values: [String]?
        @Named("Name")
        public var name: String?

        public init(key: Amazon.SSM.AttachmentsSource.Key? = nil, values: [String]? = nil, name: String? = nil) {
            self.key = key
            self.values = values
            self.name = name
        }
    }
}

extension Amazon.SSM.AttachmentsSource.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SourceUrl": .sourceUrl
            case "S3FileUrl": .s3FileUrl
            case "AttachmentReference": .attachmentReference
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sourceUrl: "SourceUrl"
        case .s3FileUrl: "S3FileUrl"
        case .attachmentReference: "AttachmentReference"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.AttachmentsSource {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sourceUrl
        case s3FileUrl
        case attachmentReference
        case other(String)
    }
}
