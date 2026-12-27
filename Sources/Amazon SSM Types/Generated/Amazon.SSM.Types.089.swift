import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetParametersResult: Hashable, Sendable, JSON.Coded {
        @Named("Parameters")
        public var parameters: [Amazon.SSM.Parameter]?
        @Named("InvalidParameters")
        public var invalidParameters: [String]?

        public init(parameters: [Amazon.SSM.Parameter]? = nil, invalidParameters: [String]? = nil) {
            self.parameters = parameters
            self.invalidParameters = invalidParameters
        }
    }
}
