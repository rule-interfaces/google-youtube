public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelBrandingSettings: Hashable, Sendable, JSON.Coded {
        public var image: Google.YouTube.ImageSettings?
        public var channel: Google.YouTube.ChannelSettings?
        public var watch: Google.YouTube.WatchSettings?
        public var hints: [Google.YouTube.PropertyValue]?

        public init(
            image: Google.YouTube.ImageSettings? = nil,
            channel: Google.YouTube.ChannelSettings? = nil,
            watch: Google.YouTube.WatchSettings? = nil,
            hints: [Google.YouTube.PropertyValue]? = nil
        ) {
            self.image = image
            self.channel = channel
            self.watch = watch
            self.hints = hints
        }
    }
}
