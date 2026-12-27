import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeveritySummary: Hashable, Sendable, JSON.Coded {
        @Named("CriticalCount")
        public var criticalCount: Int32?
        @Named("HighCount")
        public var highCount: Int32?
        @Named("MediumCount")
        public var mediumCount: Int32?
        @Named("LowCount")
        public var lowCount: Int32?
        @Named("InformationalCount")
        public var informationalCount: Int32?
        @Named("UnspecifiedCount")
        public var unspecifiedCount: Int32?

        public init(criticalCount: Int32? = nil, highCount: Int32? = nil, mediumCount: Int32? = nil, lowCount: Int32? = nil, informationalCount: Int32? = nil, unspecifiedCount: Int32? = nil) {
            self.criticalCount = criticalCount
            self.highCount = highCount
            self.mediumCount = mediumCount
            self.lowCount = lowCount
            self.informationalCount = informationalCount
            self.unspecifiedCount = unspecifiedCount
        }
    }
}
