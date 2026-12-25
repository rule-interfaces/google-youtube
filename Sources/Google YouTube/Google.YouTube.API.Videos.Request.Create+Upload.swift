public import IETF_RFC_5646

extension Google.YouTube.API.Videos.Request.Create {
    public init(title: String, description: String, category: String = "27", language: IETF.RFC.`5646`.Tag? = nil) {
        let tag = language.map(String.init(describing:))
        self.init(
            status: .init(privacyStatus: .private, selfDeclaredMadeForKids: false, embeddable: true),
            snippet: .init(defaultLanguage: tag, title: title, defaultAudioLanguage: tag, categoryId: category, description: description)
        )
    }
}
