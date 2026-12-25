#if HTTPClient
    public import Google_YouTube
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_3986
    public import IETF_RFC_6750
    import IETF_RFC_9110

    extension Google.YouTube {
        public static func client(over client: HTTP.Client) -> HTTP.Client {
            prepared(over: client, authorization: nil, key: nil)
        }

        public static func client(over client: HTTP.Client, access: IETF.RFC.`6750`.Bearer) -> HTTP.Client {
            prepared(over: client, authorization: "Bearer " + access.token, key: nil)
        }

        public static func client(over client: HTTP.Client, key: String) -> HTTP.Client {
            prepared(over: client, authorization: nil, key: key)
        }

        private static func unreserved(_ byte: UInt8) -> Bool {
            switch byte {
            case UInt8(ascii: "a")...UInt8(ascii: "z"), UInt8(ascii: "A")...UInt8(ascii: "Z"), UInt8(ascii: "0")...UInt8(ascii: "9"), UInt8(ascii: "-"), UInt8(ascii: "."), UInt8(ascii: "_"),
                UInt8(ascii: "~"):
                true

            default:
                false
            }
        }

        private static func prepared(over client: HTTP.Client, authorization: String?, key: String?) -> HTTP.Client {
            client.prepared { request throws(HTTP.Client.Error) in
                guard case .origin = request.target else { return request }
                guard var reference = request.target.reference else { throw .malformed }
                let origin = Self.origin(serving: reference)
                var request = request
                if let authorization, request.headers[.authorization].first == nil {
                    request.headers.append(HTTP.Field(name: .authorization, value: .init(unchecked: authorization)))
                }
                if let key {
                    guard key.utf8.allSatisfy(Self.unreserved) else { throw .malformed }
                    reference += (reference.contains("?") ? "&" : "?") + "key=" + key
                }
                do {
                    request.target = .resource(try origin.resolve(reference))
                } catch {
                    throw .malformed
                }
                return request
            }
        }
    }
#endif
