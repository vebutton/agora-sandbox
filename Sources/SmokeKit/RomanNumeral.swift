/// Converts an integer to a Roman numeral.
///
/// - Returns: The numeral in upper case (e.g. 1994 → "MCMXCIV"), or `nil` when `n` is outside 1...3999.
public func romanNumeral(_ n: Int) -> String? {
    guard (1...3999).contains(n) else { return nil }

    let symbols: [(Int, String)] = [
        (1000, "M"), (900, "CM"), (500, "D"), (400, "CD"),
        (100, "C"), (90, "XC"), (50, "L"), (40, "XL"),
        (10, "X"), (9, "IX"), (5, "V"), (4, "IV"), (1, "I"),
    ]

    var remaining = n
    var numeral = ""
    for (value, symbol) in symbols {
        while remaining >= value {
            numeral += symbol
            remaining -= value
        }
    }
    return numeral
}
