public import Cardinal
public import Google_YouTube

extension Google.YouTube.Video {
    public static func invented(_ number: Cardinal) -> Self {
        Self(id: "video-\(number)", status: .init(privacyStatus: .private, uploadStatus: .uploaded))
    }
}
