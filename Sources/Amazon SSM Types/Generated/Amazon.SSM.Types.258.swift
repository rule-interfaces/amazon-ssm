import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompliantSummary: Hashable, Sendable, JSON.Coded {
        @Named("CompliantCount")
        public var compliantCount: Int32?
        @Named("SeveritySummary")
        public var severitySummary: Amazon.SSM.SeveritySummary?

        public init(compliantCount: Int32? = nil, severitySummary: Amazon.SSM.SeveritySummary? = nil) {
            self.compliantCount = compliantCount
            self.severitySummary = severitySummary
        }
    }
}
