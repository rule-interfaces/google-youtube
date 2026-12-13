public import Google_Youtube

extension Google.YouTube.Uploads {
    public static func holding(_ held: Google.YouTube.Holding) -> Self {
        Self(
            start: { input throws(Google.YouTube.Failure) in try await held.start(input) },
            send: { input throws(Google.YouTube.Failure) in try await held.send(input) }
        )
    }
}
