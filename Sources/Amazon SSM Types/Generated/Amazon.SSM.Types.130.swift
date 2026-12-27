import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowTaskParameterValueExpression: Hashable, Sendable, JSON.Coded {
        @Named("Values")
        public var values: [String]?

        public init(values: [String]? = nil) {
            self.values = values
        }
    }
}

extension Amazon.SSM.MaintenanceWindowTaskParameterValueExpression: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "values": values.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}
