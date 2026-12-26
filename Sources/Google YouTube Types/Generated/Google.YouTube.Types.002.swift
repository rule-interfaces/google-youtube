import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entity: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("typeId")
        public var typeId: String?
        public var url: String?

        public init(id: String? = nil, typeId: String? = nil, url: String? = nil) {
            self.id = id
            self.typeId = typeId
            self.url = url
        }
    }
}
