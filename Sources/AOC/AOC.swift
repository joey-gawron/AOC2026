// The Swift Programming Language
// https://docs.swift.org/swift-book
//
// Swift Argument Parser
// https://swiftpackageindex.com/apple/swift-argument-parser/documentation

import ArgumentParser
import Foundation

/// A description
@main
struct AOC: ParsableCommand {
    @Argument(help: "File to read.")
    var fd: String

    mutating func run() throws {
        print("Hello, world!")
        let lines = readLines(path: fd)
        dayOne(input: lines)
    }

    // Reading lines of text from a file
    func readLines(path: String) -> [String] {
        // Opening file
        var contents = ""
        do {
            contents = try String(contentsOfFile: fd, encoding: .utf8)
        } catch {
            contents = ""

        }

        // 2. Split into an array of lines (omitting empty trailing lines)
        let lines = contents.split(whereSeparator: \.isNewline)

        let stings = lines.map { String($0) }
        return stings
    }
    // Daily problems
    //
    // Day 1
    func dayOne(input: [String]) {
        var inputDict: [String: Int] = [:]
        // Putting values into dict
        for str in input {
            if inputDict.keys.contains(str) {
                let oldVal: Int = inputDict[str] ?? 0
                inputDict.updateValue(oldVal + 1, forKey: str)
            } else {
                inputDict.updateValue(1, forKey: str)
            }
        }
        // Parsing dict to get top 3
        // print(emptyDict)
        // sorting dictionary
        let sortedDict = inputDict.sorted{$0.value < $1.value}
        print(sortedDict)
        let val0 = Int(sortedDict[0].key) ?? 0
        let val1 = Int(sortedDict[1].key) ?? 0
        let val2 = Int(sortedDict[2].key) ?? 0
        let ans =  val0 * val1 * val2
        print(ans)
    }

}
