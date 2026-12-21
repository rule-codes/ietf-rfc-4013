public import IETF_RFC_3454

extension IETF.RFC.`4013` {

    @frozen public struct Prepared: Sendable, Hashable {

        public let value: String

        public init(
            _ string: String,
            as strings: IETF.RFC.`3454`.Profile.Strings = .stored
        ) throws(IETF.RFC.`3454`.Error) {
            self.value = try IETF.RFC.`4013`.profile.prepare(string, as: strings)
        }
    }
}

extension IETF.RFC.`4013`.Prepared {

    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.value.utf8.elementsEqual(rhs.value.utf8)
    }

    public func hash(into hasher: inout Hasher) {
        for byte in value.utf8 { hasher.combine(byte) }
    }
}
