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
        dayFourPartOne(input: lines)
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

        let strings = lines.map { String($0) }
        return strings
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

    func dayTwoPartTwo(input: [String]) {
        let myInput = input[0]
        var myDict = ["r": 0, "o": 0, "y": 0, "g": 0, "b": 0, "v": 0]
        for chr in myInput {
            switch chr {
            case "r":
                myDict["r"] = myDict["r"]! + 1
            case "o":
                myDict["o"] = myDict["o"]! + 1
            case "y":
                myDict["y"] = 1 + myDict["y"]!
            case "g":
                myDict["g"] = 1 + myDict["g"]!
            case "b":
                myDict["b"] = 1 + myDict["b"]!
            case "v":
                myDict["v"] = 1 + myDict["v"]!
            default:
                print("whot")
            }
        }
        //print(myDict)
        let rval = (myDict["r"]! * 6) - 1
        let oval = (myDict["o"]! * 6) - 1
        let yval = (myDict["y"]! * 6) - 1
        let gval = (myDict["g"]! * 6) - 1
        let vval = (myDict["v"]! * 6) - 1
        let ans: Int =
            rval + oval + yval
            + gval + vval
        print(ans)
    }

    class Graph {
        // Internal Graph Data
        var data: [String] = []
        // how tall is the graph
        var maxY = 0
        // How wide is the graph
        var maxX = 0
        // All tree locations
        var treeLocations: [[Int]] = [[]]
        init(data: [String]) {
            self.data = data
            // Generating some static data to reuse
            self.maxX = data[0].count
            self.maxY = data.count
            getAllTrees()
            var currentSum = 0
            for tree in treeLocations {
                currentSum = currentSum + checkAllPossibleSquares(locationX: tree[0], locationY: tree[1])
            }
            print(currentSum)
        }
        /// Gets the location of all the trees in an easily accesible list
        func getAllTrees() {
            // Iterate through data collecting all of the trees
            for (yposition, y) in data.enumerated() {
                for (xposisition, x) in y.enumerated() {
                    if x == "#" {
                        treeLocations.append([xposisition, yposition])
                    }
                }
            }
            treeLocations = treeLocations.reversed().dropLast().reversed()
            //print(treeLocations)
        }
        /// Given a specific location find all possible squares
        func checkAllPossibleSquares(locationX: Int, locationY: Int) -> Int {
            var localSum = 0
            let edge = self.maxX - locationX
            for offset in 1...edge {
                if offset != 0 {
                    if treeLocations.contains([locationX+offset, locationY+offset]), 
                    treeLocations.contains([locationX, locationY+offset]), 
                    treeLocations.contains([locationX + offset, locationY]) {
                        localSum = localSum + 1
                    }
                }
            }
            return localSum
        }

    }
    func dayThree(input: [String]) {
        let g = Graph(data: input)
        g.getAllTrees()
    }
}
