import Testing
import W3C_XML
import W3C_XML_Schema_2

@Suite
struct `W3C.XML.Schema.2.Datatype Tests` {

    typealias Datatype = W3C.XML.Schema.`2`.Datatype

    @Test
    func `every datatype comes from anyType`() {
        for datatype in Datatype.allCases {
            var top = datatype
            while let base = top.base { top = base }
            #expect(top == .anyType)
        }
    }

    @Test
    func `a datatype is known by its name in the schema namespace alone`() throws {
        #expect(Datatype(.init(.idrefs)) == .idrefs)
        #expect(Datatype.idrefs.item == .idref)
        #expect(Datatype.int.item == nil)
        #expect(Datatype(.init(namespace: nil, local: "int")) == nil)
        #expect(Datatype(.init(namespace: try .init("urn:shop"), local: "int")) == nil)
        #expect("\(W3C.XML.Schema.`2`.QName(.int))" == "{http://www.w3.org/2001/XMLSchema}int")
    }

    @Test
    func `a name takes its namespace from the scope`() throws {
        let scope = W3C.XML.Namespace.Scope([W3C.XML.Namespace(uri: "urn:shop")])
        #expect(try W3C.XML.Schema.`2`.QName(" Order ", in: scope) == .init(namespace: try .init("urn:shop"), local: "Order"))
        #expect(try W3C.XML.Schema.`2`.QName("Order", in: .init()).namespace == nil)
    }

    @Test
    func `a text that is no XML name is refused`() {
        #expect(throws: W3C.XML.Schema.`2`.Error.name("")) { try W3C.XML.Schema.`2`.QName("  ", in: .init()) }
        #expect(throws: W3C.XML.Schema.`2`.Error.name("1st")) { try W3C.XML.Schema.`2`.QName("1st", in: .init()) }
    }
}
