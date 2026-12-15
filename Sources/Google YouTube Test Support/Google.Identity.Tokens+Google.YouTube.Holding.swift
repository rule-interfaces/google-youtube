public import Google_Identity
internal import Google_Identity_Test_Support
public import Google_YouTube

extension Google.Identity.Tokens {
    public static func holding(_ held: Google.YouTube.Holding) -> Self {
        Self(create: { input throws(Google.Identity.Failure) in
            let grant = input.grant
            guard grant.client == Google.Identity.Credential.invented.id, grant.secret == Google.Identity.Credential.invented.secret else {
                throw .refused(Google.Identity.Error(reason: "invalid_client", message: "Unauthorized"), .unauthorized)
            }
            switch grant.kind {
            case .code where grant.code == "code-invented":
                return Google.Identity.Token(access: Google.YouTube.Holding.access, refresh: held.refresh, expiry: 3599)

            case .refresh where grant.refreshToken == held.refresh:
                return Google.Identity.Token(access: Google.YouTube.Holding.access, expiry: 3599)

            default:
                throw .refused(Google.Identity.Error(reason: "invalid_grant", message: "Token has been expired or revoked."), .badRequest)
            }
        })
    }
}
