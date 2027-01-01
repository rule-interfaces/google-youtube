public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelBrandingSettings: Hashable, Sendable, JSON.Coded {
        public var channel: Google.YouTube.ChannelSettings?
        public var hints: [Google.YouTube.PropertyValue]?
        public var image: Google.YouTube.ImageSettings?
        public var watch: Google.YouTube.WatchSettings?

        @inline(never)
        public init(
            channel: Google.YouTube.ChannelSettings? = nil,
            hints: [Google.YouTube.PropertyValue]? = nil,
            image: Google.YouTube.ImageSettings? = nil,
            watch: Google.YouTube.WatchSettings? = nil
        ) {
            self.channel = channel
            self.hints = hints
            self.image = image
            self.watch = watch
        }
    }
}
