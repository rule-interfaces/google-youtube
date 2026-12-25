extension Google.YouTube.API.Videos.Request.Replace {
    public static func `public`(_ id: String) -> Self {
        Self(status: .init(privacyStatus: .public, selfDeclaredMadeForKids: false, embeddable: true), id: id)
    }
}
