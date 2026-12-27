public import W3C_XML

extension W3C.XML.Schema.`2` {

    public struct SimpleType: Sendable, Hashable {

        public var name: String?

        public var variety: Variety

        public init(name: String? = nil, variety: Variety) {
            self.name = name
            self.variety = variety
        }
    }
}

extension W3C.XML.Schema.`2`.SimpleType {

    public init(_ element: W3C.XML.Element, in scope: W3C.XML.Namespace.Scope) throws(W3C.XML.Schema.`2`.Error) {
        let scope = scope.entering(element)
        for child in element.children {
            guard let variety = try Variety(child, in: scope) else { continue }
            self.init(name: element.attribute("name"), variety: variety)
            return
        }
        throw .missing(attribute: "restriction, list or union", of: element.attribute("name") ?? element.name.local)
    }

    public var enumeration: [String] {
        guard case .restriction(_, let facets) = variety else { return [] }
        return facets.compactMap { facet in
            guard case .enumeration(let value) = facet else { return nil }
            return value
        }
    }
}
