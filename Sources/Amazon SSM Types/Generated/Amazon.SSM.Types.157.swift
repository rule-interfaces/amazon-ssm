import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alarm: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
