import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Amazon.SSM.Failure {
    @frozen public struct Refusal: Hashable, Sendable {
        public init() {}
    }
}

extension Amazon.SSM.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Amazon.SSM.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Amazon.SSM.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Amazon.SSM.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Amazon.SSM.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        guard let name = explanation?.type ?? input.headers[Self.type].first?.text else { return .refused(input.status, reason: nil) }
        return .refused(
            input.status,
            reason: .init(
                code: Self.code(name),
                message: explanation?.message ?? explanation?.words,
                request: input.headers[Self.request].first?.text
            )
        )
    }

    public func serialize(_ output: Amazon.SSM.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let reason) = output else { throw .unprintable }
        buffer.status = status
        buffer.content = nil
        buffer.headers.remove(.contentType)
        guard let reason else { return }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Amazon.SSM.Failure.Explanation.coder.serialize(.init(type: reason.code, message: reason.message), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/x-amz-json-1.1")))
        if let request = reason.request { buffer.headers.append(HTTP.Field(name: Self.request, value: .init(unchecked: request))) }
    }

    static var type: HTTP.Field.Name { .init(unchecked: "x-amzn-errortype") }

    static var request: HTTP.Field.Name { .init(unchecked: "x-amzn-requestid") }

    static func code(_ name: String) -> String {
        let local = name.split(separator: "#").last ?? ""
        return String(local.split(separator: ":").first ?? "")
    }
}
