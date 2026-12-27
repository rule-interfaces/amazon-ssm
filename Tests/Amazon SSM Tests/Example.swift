import Byte
import File_System
import JSON

struct Example: Sendable, CustomStringConvertible {
    let operation: String
    let title: String
    let input: JSON
    let output: JSON?

    var description: String { "\(operation): \(title)" }
}

extension Example {
    static func all() throws -> [Self] {
        let folder = #filePath.split(separator: "/", omittingEmptySubsequences: false).dropLast(2).joined(separator: "/")
        let content = try File(File.Path("\(folder)/Fixtures/smithy.json")).read.bytes()
        let model = try JSON.coder.parse(content.span)
        var examples: [Self] = []
        for (name, shape) in model["shapes"].object ?? [] {
            for example in shape["traits"]["smithy.api#examples"].array ?? [] {
                examples.append(
                    Self(
                        operation: String(name.split(separator: "#").last ?? ""),
                        title: example["title"].value.string ?? "",
                        input: example["input"].isNull ? JSON.object([]) : example["input"],
                        output: example["output"].isNull ? Optional<JSON>.none : example["output"]
                    )
                )
            }
        }
        return examples
    }

    static func flat(_ json: JSON, at path: String = "") -> [String] {
        if let object = json.object { return ["\(path){}"] + object.flatMap { flat($0.value, at: "\(path).\($0.key)") } }
        if let array = json.array { return ["\(path)[]"] + array.enumerated().flatMap { flat($0.element, at: "\(path)[\($0.offset)]") } }
        return ["\(path)=" + (json.value.string.map { "\"\($0)\"" } ?? "\(json.value)")]
    }

    static func members(_ content: [Byte]?) throws -> [String] {
        let content = content ?? []
        return flat(try JSON.coder.parse(content.span)).sorted()
    }
}
