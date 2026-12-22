import IETF_RFC_4013
import Testing

enum `IETF.RFC.4013 Tests` {}

extension `IETF.RFC.4013 Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.4013 Tests`.Test.Unit {

    @Test
    func `the examples of section 3 give their outputs`() throws {
        #expect(try IETF.RFC.`4013`.Prepared("I\u{00AD}X").value == "IX")
        #expect(try IETF.RFC.`4013`.Prepared("user").value == "user")
        #expect(try IETF.RFC.`4013`.Prepared("USER").value == "USER")
        #expect(try IETF.RFC.`4013`.Prepared("\u{00AA}").value == "a")
        #expect(try IETF.RFC.`4013`.Prepared("\u{2168}").value == "IX")
        #expect(try IETF.RFC.`4013`.Prepared("USER") != IETF.RFC.`4013`.Prepared("user"))
    }

    @Test
    func `strings that prepare to the same bytes are one element of a set`() throws {
        let prepared: Set = [try IETF.RFC.`4013`.Prepared("I\u{00AD}X"), try IETF.RFC.`4013`.Prepared("\u{2168}")]
        #expect(prepared == [try IETF.RFC.`4013`.Prepared("IX")])
    }

    @Test
    func `a non-ASCII space becomes SPACE`() throws {
        #expect(try IETF.RFC.`4013`.Prepared("a\u{00A0}b").value == "a b")
    }
}

extension `IETF.RFC.4013 Tests`.Test.`Edge Case` {

    @Test
    func `the errors of section 3 are refused`() {
        #expect(throws: IETF.RFC.`3454`.Error.prohibited("\u{0007}")) { try IETF.RFC.`4013`.Prepared("\u{0007}") }
        #expect(throws: IETF.RFC.`3454`.Error.bidirectional) { try IETF.RFC.`4013`.Prepared("\u{0627}1") }
    }

    @Test
    func `a stored string refuses what Unicode 3.2 did not assign, and a query allows it`() throws {
        #expect(throws: IETF.RFC.`3454`.Error.unassigned("\u{0221}")) { try IETF.RFC.`4013`.Prepared("\u{0221}") }
        #expect(try IETF.RFC.`4013`.Prepared("\u{0221}", as: .query).value == "\u{0221}")
    }
}
