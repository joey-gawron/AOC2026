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
        let lines = readLines(path: fd)
        dayTwo(input: lines)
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
        let sortedDict = inputDict.sorted { $0.value < $1.value }
        print(sortedDict)
        let val0 = Int(sortedDict[0].key) ?? 0
        let val1 = Int(sortedDict[1].key) ?? 0
        let val2 = Int(sortedDict[2].key) ?? 0
        let ans = val0 * val1 * val2
        print(ans)
    }
    // ROYGBV
    let sequenc = "roygbv"

    func distanceBetween(currentLoc: Int, nextLoc: Int) -> Int {
        var delta = nextLoc - currentLoc
        if delta <= 0 {
            delta = delta + sequenc.count
        }
        print("delta \(delta)")
        return delta
    }
    func dayTwo(input: [String]) {
        let inputStr = input[0]
        // print("inputStr: \(inputStr)")
        var count = 0
        var location = 0
        for chr in inputStr {
            if let loc = sequenc.firstIndex(of: chr) {
                var nextLoc = sequenc.distance(
                    from: sequenc.startIndex, to: loc)
                count = count + distanceBetween(currentLoc: location, nextLoc: nextLoc)
                location = nextLoc
            }
        }
        print("my count \(count)")
    }

}
