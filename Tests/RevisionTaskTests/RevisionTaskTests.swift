import Foundation
import Testing

private final class TestBundleMarker: NSObject {}

@Suite("Class picnic")
struct RevisionTaskTests {
    private func runProgram(input: String) throws -> String {
        var directory = Bundle(for: TestBundleMarker.self).bundleURL
        var executable: URL?
        for _ in 0..<8 {
            let candidate = directory.appendingPathComponent("RevisionTask")
            if FileManager.default.isExecutableFile(atPath: candidate.path) {
                executable = candidate
                break
            }
            directory.deleteLastPathComponent()
        }
        let program = try #require(executable, "Could not locate the built RevisionTask executable.")
        let process = Process()
        process.executableURL = program
        let stdin = Pipe()
        let stdout = Pipe()
        process.standardInput = stdin
        process.standardOutput = stdout
        process.standardError = stdout
        try process.run()
        stdin.fileHandleForWriting.write(Data(input.utf8))
        try stdin.fileHandleForWriting.close()
        let data = stdout.fileHandleForReading.readDataToEndOfFile()
        process.waitUntilExit()
        #expect(process.terminationStatus == 0, "The program should exit successfully.")
        return String(decoding: data, as: UTF8.self)
    }

    private func containsAmount(_ amount: String, in output: String) -> Bool {
        output.range(of: "(?<![0-9.])" + amount + "(?:0)?(?![0-9.])", options: .regularExpression) != nil
    }

    @Test("Both purchases calculate their costs and the drink is packed")
    func examplePurchases() throws {
        let output = try runProgram(input: "Bread\n2\n1.25\nJuice\n3\n2.50\n")
        #expect(output.contains("Bread"))
        #expect(containsAmount("2\\.5", in: output))
        #expect(containsAmount("17\\.5", in: output))
        #expect(containsAmount("7\\.5", in: output))
        #expect(containsAmount("12\\.5", in: output))
        let bananas = try #require(output.range(of: "Pack Bananas"))
        let crackers = try #require(output.range(of: "Pack Crackers"))
        let juice = try #require(output.range(of: "Pack Juice"))
        #expect(bananas.lowerBound < crackers.lowerBound)
        #expect(crackers.lowerBound < juice.lowerBound)
    }

    @Test("Other quantities and prices affect the totals")
    func differentPurchases() throws {
        let output = try runProgram(input: "Cheese\n4\n1.50\nMilk\n2\n3.25\n")
        #expect(output.contains("Cheese"))
        #expect(containsAmount("6(?:\\.0+)?", in: output))
        #expect(containsAmount("14(?:\\.0+)?", in: output))
        #expect(containsAmount("6\\.5", in: output))
        #expect(containsAmount("13\\.5", in: output))
        #expect(output.contains("Pack Milk"))
    }

    @Test("End of input uses the missing-item message and default drink")
    func missingInput() throws {
        let output = try runProgram(input: "")
        #expect(output.contains("No item entered."))
        #expect(output.contains("Pack Water"))
    }

    @Test("Invalid quantity and price are handled without crashing")
    func invalidNumbers() throws {
        let output = try runProgram(input: "Bread\nmany\n1.25\nJuice\n3\nexpensive\n")
        let lines = output.split(separator: "\n").map { $0.lowercased() }
        let guidance = lines.filter {
            $0.contains("invalid") || $0.contains("valid") || $0.contains("example")
                || $0.contains("number") || $0.contains("enter")
        }
        #expect(guidance.count >= 2, "Explain valid input for each failed conversion.")
        #expect(output.contains("Pack Juice"))
    }
}
