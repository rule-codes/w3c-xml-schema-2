import Testing
import W3C_XML
import W3C_XML_Schema_2

@Suite
struct `W3C.XML.Schema.2.Facet Tests` {

    typealias Facet = W3C.XML.Schema.`2`.Facet

    private static func read(_ name: String, _ attributes: String) throws -> Facet? {
        try Facet(W3C.XML.Document(#"<xs:\#(name) xmlns:xs="http://www.w3.org/2001/XMLSchema" \#(attributes)/>"#).root)
    }

    @Test(
        arguments: [
            ("length", .length("4")),
            ("minLength", .minLength("4")),
            ("maxLength", .maxLength("4")),
            ("pattern", .pattern("4")),
            ("enumeration", .enumeration("4")),
            ("whiteSpace", .whiteSpace("4")),
            ("maxInclusive", .maxInclusive("4")),
            ("maxExclusive", .maxExclusive("4")),
            ("minExclusive", .minExclusive("4")),
            ("minInclusive", .minInclusive("4")),
            ("totalDigits", .totalDigits("4")),
            ("fractionDigits", .fractionDigits("4")),
            ("explicitTimezone", .explicitTimezone("4")),
        ] as [(String, Facet)]
    )
    func `each facet is read from its element with its value`(name: String, facet: Facet) throws {
        #expect(try Self.read(name, #"value="4""#) == facet)
    }

    @Test
    func `an assertion holds its test, and another element is no facet`() throws {
        #expect(try Self.read("assertion", #"test="$value &gt; 0""#) == .assertion("$value > 0"))
        #expect(try Self.read("annotation", "") == nil)
    }
}
