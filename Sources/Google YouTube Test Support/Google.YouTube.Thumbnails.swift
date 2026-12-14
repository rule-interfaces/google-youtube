public import Google_YouTube

extension Google.YouTube.Thumbnails {
    public static func holding(_ held: Google.YouTube.Holding) -> Self {
        Self(set: { input throws(Google.YouTube.Failure) in try await held.set(input) })
    }
}
