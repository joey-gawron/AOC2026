let sequence = "roygbv"
func dayFourPartOne(input: [String]) {
    for barcode in input {
        print("Current barcode: \(barcode)")
        for code in barcode {
            switch code {
            case "r":
                print("r")
            default:
                print("you're not supposed to be here")
            }
        }
    }
}
