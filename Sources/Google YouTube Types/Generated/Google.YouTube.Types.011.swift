import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandPartner: Hashable, Sendable, JSON.Coded {
        @Named("channelHandle")
        public var channelHandle: String?
        @Named("channelId")
        public var channelId: String?

        public init(channelHandle: String? = nil, channelId: String? = nil) {
            self.channelHandle = channelHandle
            self.channelId = channelId
        }
    }
}
