import Testing
import W3C_XML
import W3C_XML_Schema_2

@Suite
struct `W3C.XML.Schema.2.SimpleType Tests` {

    typealias SimpleType = W3C.XML.Schema.`2`.SimpleType

    private static func read(_ text: String) throws -> SimpleType {
        let root = try W3C.XML.Document(#"<xs:schema xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:t="urn:shop">\#(text)</xs:schema>"#).root
        return try SimpleType(try #require(root.children.first), in: W3C.XML.Namespace.Scope(root.namespaces))
    }

    @Test
    func `a restriction holds its base and its facets in order`() throws {
        let type = try Self.read(
            #"<xs:simpleType name="Colour"><xs:annotation/><xs:restriction base="xs:token"><xs:enumeration value="red"/><xs:enumeration value="blue"/><xs:maxLength value="4"/></xs:restriction></xs:simpleType>"#
        )
        #expect(type.name == "Colour")
        #expect(type.enumeration == ["red", "blue"])
        #expect(type.variety == .restriction(of: .named(.init(.token)), facets: [.enumeration("red"), .enumeration("blue"), .maxLength("4")]))
    }

    @Test
    func `a list and a union hold named and inline types`() throws {
        let list = try Self.read(#"<xs:simpleType><xs:list itemType="t:Size"/></xs:simpleType>"#)
        #expect(list.variety == .list(of: .named(.init(namespace: try .init("urn:shop"), local: "Size"))))
        let union = try Self.read(
            #"<xs:simpleType><xs:union memberTypes="xs:int xs:date"><xs:simpleType><xs:list itemType="xs:int"/></xs:simpleType></xs:union></xs:simpleType>"#
        )
        #expect(union.variety == .union(of: [.named(.init(.int)), .named(.init(.date)), .inline(.init(variety: .list(of: .named(.init(.int)))))]))
        #expect(union.enumeration.isEmpty)
    }

    @Test
    func `what is missing or undeclared is refused`() throws {
        #expect(throws: W3C.XML.Schema.`2`.Error.prefix("q:Size")) { try Self.read(#"<xs:simpleType><xs:list itemType="q:Size"/></xs:simpleType>"#) }
        #expect(throws: W3C.XML.Schema.`2`.Error.missing(attribute: "base", of: "restriction")) {
            try Self.read("<xs:simpleType><xs:restriction/></xs:simpleType>")
        }
        #expect(throws: W3C.XML.Schema.`2`.Error.missing(attribute: "value", of: "length")) {
            try Self.read(#"<xs:simpleType><xs:restriction base="xs:string"><xs:length/></xs:restriction></xs:simpleType>"#)
        }
    }
}
