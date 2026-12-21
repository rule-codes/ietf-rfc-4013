public import IETF_RFC
public import IETF_RFC_3454

extension IETF.RFC {

    @frozen public enum `4013` {}
}

extension IETF.RFC.`4013` {

    public static let profile = IETF.RFC.`3454`.Profile(
        mappings: [.init(.c12, to: [" "]), .init(.b1, to: [])],
        normalized: true,
        prohibited: [.c12, .c21, .c22, .c3, .c4, .c5, .c6, .c7, .c8, .c9],
        bidirectional: true,
        unassigned: .a1
    )
}
