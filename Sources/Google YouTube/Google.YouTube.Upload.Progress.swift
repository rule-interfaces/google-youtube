extension Google.YouTube.Upload {
    @frozen public enum Progress: Hashable {
        case received(Int)
        case done(Google.YouTube.Video)
    }
}
