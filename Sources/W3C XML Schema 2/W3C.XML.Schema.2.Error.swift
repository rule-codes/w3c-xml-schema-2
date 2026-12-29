extension W3C.XML.Schema.`2` {

    public enum Error: Swift.Error, Hashable {

        case prefix(String)

        case name(String)

        case missing(attribute: String, of: String)

        case value(String, attribute: String, of: String)

        case unexpected(element: String, in: String)
    }
}
