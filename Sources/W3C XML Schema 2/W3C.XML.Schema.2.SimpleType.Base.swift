extension W3C.XML.Schema.`2`.SimpleType {

    public enum Base: Sendable, Hashable {

        case named(W3C.XML.Schema.`2`.QName)

        indirect case inline(W3C.XML.Schema.`2`.SimpleType)
    }
}
