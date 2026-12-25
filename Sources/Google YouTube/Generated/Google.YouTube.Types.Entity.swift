import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entity: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var url: String?
        @Named("typeId")
        public var typeId: String?

        public init(id: String? = nil, url: String? = nil, typeId: String? = nil) {
            self.id = id
            self.url = url
            self.typeId = typeId
        }
    }
}
