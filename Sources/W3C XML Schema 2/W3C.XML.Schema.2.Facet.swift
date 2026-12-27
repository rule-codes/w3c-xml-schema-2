public import W3C_XML

extension W3C.XML.Schema.`2` {

    public enum Facet: Sendable, Hashable {

        case length(String)
        case minLength(String)
        case maxLength(String)
        case pattern(String)
        case enumeration(String)
        case whiteSpace(String)
        case maxInclusive(String)
        case maxExclusive(String)
        case minExclusive(String)
        case minInclusive(String)
        case totalDigits(String)
        case fractionDigits(String)
        case assertion(String)
        case explicitTimezone(String)
    }
}

extension W3C.XML.Schema.`2`.Facet {

    public init?(_ element: W3C.XML.Element) throws(W3C.XML.Schema.`2`.Error) {
        let make: (String) -> Self
        switch element.name.local {
        case "length": make = Self.length
        case "minLength": make = Self.minLength
        case "maxLength": make = Self.maxLength
        case "pattern": make = Self.pattern
        case "enumeration": make = Self.enumeration
        case "whiteSpace": make = Self.whiteSpace
        case "maxInclusive": make = Self.maxInclusive
        case "maxExclusive": make = Self.maxExclusive
        case "minExclusive": make = Self.minExclusive
        case "minInclusive": make = Self.minInclusive
        case "totalDigits": make = Self.totalDigits
        case "fractionDigits": make = Self.fractionDigits
        case "explicitTimezone": make = Self.explicitTimezone

        case "assertion":
            self = .assertion(element.attribute("test") ?? "")
            return

        default: return nil
        }
        guard let value = element.attribute("value") else { throw .missing(attribute: "value", of: element.name.local) }
        self = make(value)
    }
}
