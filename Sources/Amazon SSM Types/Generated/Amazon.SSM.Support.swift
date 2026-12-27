public import JSON

extension Amazon.SSM {
    public static func origin(region: String = "us-east-1") -> String {
        "https://ssm.\(region).amazonaws.com"
    }

    public static func dualStackOrigin(region: String = "us-east-1") -> String {
        "https://ssm.\(region).api.aws"
    }

    public static func fipsOrigin(region: String = "us-east-1") -> String {
        "https://ssm-fips.\(region).amazonaws.com"
    }

    public static func fipsDualStackOrigin(region: String = "us-east-1") -> String {
        "https://ssm-fips.\(region).api.aws"
    }
}

extension Amazon.SSM {
    public static func has(_ json: JSON, _ keys: [String]) -> Bool {
        let present = Set((json.object ?? []).map(\.key))
        return keys.allSatisfy(present.contains)
    }
}

extension Amazon.SSM {
    public struct Alternatives<Output>: Sendable {
        let read: @Sendable (JSON) throws(JSON.Error) -> Output
        let write: @Sendable (Output) throws(JSON.Error) -> JSON

        public init(
            read: @escaping @Sendable (JSON) throws(JSON.Error) -> Output,
            write: @escaping @Sendable (Output) throws(JSON.Error) -> JSON
        ) {
            self.read = read
            self.write = write
        }
    }
}

extension Amazon.SSM.Alternatives: JSON.Coding {
    public typealias Input = JSON.Span.Stream
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Output { try read(try JSON.coder.parse(&input)) }

    public func serialize(_ output: borrowing Output, into buffer: inout [UInt8]) throws(JSON.Error) {
        JSON.Encode.encode(try write(copy output).value, into: &buffer)
    }
}
