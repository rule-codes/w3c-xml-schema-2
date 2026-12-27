extension W3C.XML.Schema.`2` {

    public enum Datatype: String, Sendable, Hashable, CaseIterable {

        case anyType
        case anySimpleType
        case anyAtomicType
        case string
        case boolean
        case decimal
        case float
        case double
        case duration
        case dateTime
        case time
        case date
        case gYearMonth
        case gYear
        case gMonthDay
        case gDay
        case gMonth
        case hexBinary
        case base64Binary
        case anyURI
        case qName = "QName"
        case notation = "NOTATION"
        case normalizedString
        case token
        case language
        case nmtoken = "NMTOKEN"
        case nmtokens = "NMTOKENS"
        case name = "Name"
        case ncName = "NCName"
        case id = "ID"
        case idref = "IDREF"
        case idrefs = "IDREFS"
        case entity = "ENTITY"
        case entities = "ENTITIES"
        case integer
        case nonPositiveInteger
        case negativeInteger
        case long
        case int
        case short
        case byte
        case nonNegativeInteger
        case unsignedLong
        case unsignedInt
        case unsignedShort
        case unsignedByte
        case positiveInteger
        case yearMonthDuration
        case dayTimeDuration
        case dateTimeStamp
    }
}

extension W3C.XML.Schema.`2`.Datatype {

    public init?(_ name: W3C.XML.Schema.`2`.QName) {
        guard name.isSchema else { return nil }
        self.init(rawValue: name.local)
    }

    public var base: Self? {
        switch self {
        case .anyType: nil
        case .anySimpleType: .anyType
        case .anyAtomicType, .nmtokens, .idrefs, .entities: .anySimpleType

        case .string, .boolean, .decimal, .float, .double, .duration, .dateTime, .time, .date, .gYearMonth, .gYear, .gMonthDay, .gDay,
            .gMonth, .hexBinary, .base64Binary, .anyURI, .qName, .notation:
            .anyAtomicType

        case .normalizedString: .string
        case .token: .normalizedString
        case .language, .nmtoken, .name: .token
        case .ncName: .name
        case .id, .idref, .entity: .ncName
        case .integer: .decimal
        case .nonPositiveInteger, .long, .nonNegativeInteger: .integer
        case .negativeInteger: .nonPositiveInteger
        case .int: .long
        case .short: .int
        case .byte: .short
        case .unsignedLong, .positiveInteger: .nonNegativeInteger
        case .unsignedInt: .unsignedLong
        case .unsignedShort: .unsignedInt
        case .unsignedByte: .unsignedShort
        case .yearMonthDuration, .dayTimeDuration: .duration
        case .dateTimeStamp: .dateTime
        }
    }

    public var item: Self? {
        switch self {
        case .nmtokens: .nmtoken
        case .idrefs: .idref
        case .entities: .entity
        default: nil
        }
    }
}
