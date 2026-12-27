import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NonCompliantSummary: Hashable, Sendable, JSON.Coded {
        @Named("NonCompliantCount")
        public var nonCompliantCount: Int32?
        @Named("SeveritySummary")
        public var severitySummary: Amazon.SSM.SeveritySummary?

        public init(nonCompliantCount: Int32? = nil, severitySummary: Amazon.SSM.SeveritySummary? = nil) {
            self.nonCompliantCount = nonCompliantCount
            self.severitySummary = severitySummary
        }
    }
}
