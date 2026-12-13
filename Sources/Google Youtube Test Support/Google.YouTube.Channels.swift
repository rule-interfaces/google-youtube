public import Google_Youtube

extension Google.YouTube.Channels {
    public static func holding(_ held: Google.YouTube.Holding) -> Self {
        Self(mine: { input throws(Google.YouTube.Failure) in
            try held.authorized(input.access)
            return Google.YouTube.List(items: [held.channel])
        })
    }
}
