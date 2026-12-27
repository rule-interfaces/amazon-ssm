import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patch: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String?
        @Named("ReleaseDate")
        public var releaseDate: Double?
        @Named("Title")
        public var title: String?
        @Named("Description")
        public var description: String?
        @Named("ContentUrl")
        public var contentUrl: String?
        @Named("Vendor")
        public var vendor: String?
        @Named("ProductFamily")
        public var productFamily: String?
        @Named("Product")
        public var product: String?
        @Named("Classification")
        public var classification: String?
        @Named("MsrcSeverity")
        public var msrcSeverity: String?
        @Named("KbNumber")
        public var kbNumber: String?
        @Named("MsrcNumber")
        public var msrcNumber: String?
        @Named("Language")
        public var language: String?
        @Named("AdvisoryIds")
        public var advisoryIds: [String]?
        @Named("BugzillaIds")
        public var bugzillaIds: [String]?
        @Named("CVEIds")
        public var cveIds: [String]?
        @Named("Name")
        public var name: String?
        @Named("Epoch")
        public var epoch: Int32?
        @Named("Version")
        public var version: String?
        @Named("Release")
        public var release: String?
        @Named("Arch")
        public var arch: String?
        @Named("Severity")
        public var severity: String?
        @Named("Repository")
        public var repository: String?

        public init(
            id: String? = nil,
            releaseDate: Double? = nil,
            title: String? = nil,
            description: String? = nil,
            contentUrl: String? = nil,
            vendor: String? = nil,
            productFamily: String? = nil,
            product: String? = nil,
            classification: String? = nil,
            msrcSeverity: String? = nil,
            kbNumber: String? = nil,
            msrcNumber: String? = nil,
            language: String? = nil,
            advisoryIds: [String]? = nil,
            bugzillaIds: [String]? = nil,
            cveIds: [String]? = nil,
            name: String? = nil,
            epoch: Int32? = nil,
            version: String? = nil,
            release: String? = nil,
            arch: String? = nil,
            severity: String? = nil,
            repository: String? = nil
        ) {
            self.id = id
            self.releaseDate = releaseDate
            self.title = title
            self.description = description
            self.contentUrl = contentUrl
            self.vendor = vendor
            self.productFamily = productFamily
            self.product = product
            self.classification = classification
            self.msrcSeverity = msrcSeverity
            self.kbNumber = kbNumber
            self.msrcNumber = msrcNumber
            self.language = language
            self.advisoryIds = advisoryIds
            self.bugzillaIds = bugzillaIds
            self.cveIds = cveIds
            self.name = name
            self.epoch = epoch
            self.version = version
            self.release = release
            self.arch = arch
            self.severity = severity
            self.repository = repository
        }
    }
}
