public import Google_Youtube

extension Google.YouTube.Videos {
    public static func holding(_ held: Google.YouTube.Holding) -> Self {
        Self(
            retrieve: { input throws(Google.YouTube.Failure) in try await held.retrieve(input) },
            update: { input throws(Google.YouTube.Failure) in try await held.update(input) }
        )
    }
}
