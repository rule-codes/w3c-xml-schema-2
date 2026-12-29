public import IETF_RFC_3987
public import W3C_XML

extension W3C.XML.Schema.`2` {

    public struct QName: Sendable, Hashable {

        public var namespace: IETF.RFC.`3987`.IRI.Reference?

        public var local: String

        public init(namespace: IETF.RFC.`3987`.IRI.Reference?, local: String) {
            self.namespace = namespace
            self.local = local
        }
    }
}

extension W3C.XML.Schema.`2`.QName {

    public init(_ name: W3C.XML.Name, in scope: W3C.XML.Namespace.Scope) throws(W3C.XML.Schema.`2`.Error) {
        let namespace = scope.namespace(prefix: name.prefix)
        guard name.prefix == nil || namespace != nil else { throw .prefix(name.qualified) }
        self.init(namespace: namespace, local: name.local)
    }

    public init(_ text: String, in scope: W3C.XML.Namespace.Scope) throws(W3C.XML.Schema.`2`.Error) {
        let token = String(text.drop(while: \.isWhitespace).prefix { !$0.isWhitespace })
        let name: W3C.XML.Name
        do throws(W3C.XML.Name.Error) {
            name = try W3C.XML.Name(token)
        } catch {
            throw .name(token)
        }
        try self.init(name, in: scope)
    }

    public init(_ datatype: W3C.XML.Schema.`2`.Datatype) {
        self.init(namespace: IETF.RFC.`3987`.IRI.Reference(iri: W3C.XML.Schema.`2`.namespace), local: datatype.rawValue)
    }

    public var isSchema: Bool { namespace?.value == W3C.XML.Schema.`2`.namespace.value }
}

extension W3C.XML.Schema.`2`.QName: CustomStringConvertible {

    public var description: String { namespace.map { "{\($0.value)}\(local)" } ?? local }
}
