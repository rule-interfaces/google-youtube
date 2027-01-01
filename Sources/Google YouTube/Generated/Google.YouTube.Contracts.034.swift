public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleYouTubeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resumable: Resumable.Interface, Sendable {
        public protocol Interface {
            var captions: GoogleYouTubeContracts.API.Resumable.Captions { get }
            var channelBanners: GoogleYouTubeContracts.API.Resumable.ChannelBanners { get }
            var playlistImages: GoogleYouTubeContracts.API.Resumable.PlaylistImages { get }
            var thumbnails: GoogleYouTubeContracts.API.Resumable.Thumbnails { get }
            var videos: GoogleYouTubeContracts.API.Resumable.Videos { get }
            var watermarks: GoogleYouTubeContracts.API.Resumable.Watermarks { get }
        }
    }
}

extension GoogleYouTubeContracts.API.Resumable: HTTP.Interface {}
