internal import IETF_RFC_3986

extension String {
    var removingPercentEncoding: String? {
        IETF.RFC.`3986`.percentDecodedText(self)
    }
}
