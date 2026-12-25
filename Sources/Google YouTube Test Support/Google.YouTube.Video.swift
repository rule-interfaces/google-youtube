public import Cardinal
public import Google_YouTube

extension Google.YouTube.Video {
    public static func invented(_ number: Cardinal) -> Self {
        Self(status: .init(privacyStatus: .private, uploadStatus: .uploaded), id: "video-\(number)")
    }
}
