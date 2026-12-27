import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcpProject: Hashable, Sendable, JSON.Coded {
        @Named("ProjectId")
        public var projectId: String
        @Named("ProjectDisplayName")
        public var projectDisplayName: String?

        public init(projectId: String, projectDisplayName: String? = nil) {
            self.projectId = projectId
            self.projectDisplayName = projectDisplayName
        }
    }
}
