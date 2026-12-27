import W3C_XML

extension W3C.XML.Schema.`2`.SimpleType {

    public indirect enum Variety: Sendable, Hashable {

        case restriction(of: Base, facets: [W3C.XML.Schema.`2`.Facet])

        case list(of: Base)

        case union(of: [Base])
    }
}

extension W3C.XML.Schema.`2`.SimpleType.Variety {

    init?(_ element: W3C.XML.Element, in scope: W3C.XML.Namespace.Scope) throws(W3C.XML.Schema.`2`.Error) {
        let inner = scope.entering(element)
        var inline: [W3C.XML.Schema.`2`.SimpleType.Base] = []
        for child in element.children where child.name.local == "simpleType" {
            inline.append(.inline(try W3C.XML.Schema.`2`.SimpleType(child, in: inner)))
        }
        switch element.name.local {
        case "restriction":
            var facets: [W3C.XML.Schema.`2`.Facet] = []
            for child in element.children {
                if let facet = try W3C.XML.Schema.`2`.Facet(child) { facets.append(facet) }
            }
            self = .restriction(of: try Self.base("base", of: element, inline, in: inner), facets: facets)

        case "list":
            self = .list(of: try Self.base("itemType", of: element, inline, in: inner))

        case "union":
            var members: [W3C.XML.Schema.`2`.SimpleType.Base] = []
            for name in (element.attribute("memberTypes") ?? "").split(whereSeparator: \.isWhitespace) {
                members.append(.named(try W3C.XML.Schema.`2`.QName(String(name), in: inner)))
            }
            self = .union(of: members + inline)

        default:
            return nil
        }
    }

    private static func base(
        _ attribute: String,
        of element: W3C.XML.Element,
        _ inline: [W3C.XML.Schema.`2`.SimpleType.Base],
        in scope: W3C.XML.Namespace.Scope
    ) throws(W3C.XML.Schema.`2`.Error) -> W3C.XML.Schema.`2`.SimpleType.Base {
        if let name = element.attribute(attribute) { return .named(try W3C.XML.Schema.`2`.QName(name, in: scope)) }
        guard let first = inline.first else { throw .missing(attribute: attribute, of: element.name.local) }
        return first
    }
}
