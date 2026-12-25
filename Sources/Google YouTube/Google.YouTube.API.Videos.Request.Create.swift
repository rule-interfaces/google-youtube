public import IETF_RFC_5646

extension Google.YouTube.API.Videos.Request.Create {
    public init(title: String, description: String, category: String = "27", language: IETF.RFC.`5646`.Tag? = nil) {
        let tag = language.map(String.init(describing:))
        self.init(
            snippet: .init(categoryId: category, defaultAudioLanguage: tag, defaultLanguage: tag, description: description, title: title),
            status: .init(embeddable: true, privacyStatus: .private, selfDeclaredMadeForKids: false)
        )
    }
}
