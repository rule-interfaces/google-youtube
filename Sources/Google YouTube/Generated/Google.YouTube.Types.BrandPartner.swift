import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandPartner: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String?
        @Named("channelHandle")
        public var channelHandle: String?

        public init(channelId: String? = nil, channelHandle: String? = nil) {
            self.channelId = channelId
            self.channelHandle = channelHandle
        }
    }
}
