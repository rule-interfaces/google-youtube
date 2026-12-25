extension Google.YouTube.API.Videos.Request.Replace {
    public static func `public`(_ id: String) -> Self {
        Self(id: id, status: .init(embeddable: true, privacyStatus: .public, selfDeclaredMadeForKids: false))
    }
}
