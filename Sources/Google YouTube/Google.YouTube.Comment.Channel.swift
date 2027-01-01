extension Google.YouTube.Comment {
    @frozen
    public enum Channel: Hashable {
        case owner
        case other
    }
}
