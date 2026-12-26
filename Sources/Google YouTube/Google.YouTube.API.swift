public import HTTP_Router
public import IETF_RFC_3986

extension Google.YouTube.API {
    public static func address(of call: Call) throws(HTTP.Router.Error) -> IETF.RFC.`3986`.URI {
        guard let reference = try router.request(for: call).target.reference else { throw .unprintable }
        do {
            return try Google.YouTube.origin(serving: reference).resolve(reference)
        } catch {
            throw .unprintable
        }
    }
}
