# google-youtube

Upload a video to YouTube over an HTTP client: consent, an access token, a resumable upload in parts, and making the video public.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Source

The contracts and types in `Sources/Google YouTube/Generated` are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own discovery document. That document, `Tests/Fixtures/discovery.json`, is `discoveries/youtube.v3.json` of [discovery-artifact-manager](https://github.com/googleapis/discovery-artifact-manager/blob/74974bffca749de796f2156a42beba36873053a6/discoveries/youtube.v3.json) at commit `74974bf`, fetched on 25 December 2026, unchanged. The file keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add. To write the files again:

```
swift run --traits Generator "Google YouTube Generator" generate
rule codes lint --fix --changed --rule "compound identifier"
```

## Install

- `.package(url: "https://github.com/rule-interfaces/google-youtube", branch: "main")`
- `.product(name: "Google YouTube", package: "google-youtube")`
- `.product(name: "Google YouTube HTTP Client", package: "google-youtube")`
- `.product(name: "Google YouTube Test Support", package: "google-youtube")`

## Products

- `Google YouTube` (library)
- `Google YouTube HTTP Client` (library)
- `Google YouTube Test Support` (library)

## Traits

- `HTTPClient`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Google_YouTube

- `Google.YouTube` (enum)
- `Google.YouTube.API` (struct)
- `Google.YouTube.API.Interface` (protocol)
- `Google.YouTube.Channel` (struct)
- `Google.YouTube.Channel.Snippet` (struct)
- `Google.YouTube.Channels` (struct)
- `Google.YouTube.Channels.Interface` (protocol)
- `Google.YouTube.Comment` (struct)
- `Google.YouTube.Comment.Author` (struct)
- `Google.YouTube.Comment.Channel` (enum)
- `Google.YouTube.Comment.Page` (typealias)
- `Google.YouTube.Comment.Query` (struct)
- `Google.YouTube.Comment.Snippet` (struct)
- `Google.YouTube.Comment.Thread` (struct)
- `Google.YouTube.Comment.Thread.Replies` (struct)
- `Google.YouTube.Comment.Thread.Snippet` (struct)
- `Google.YouTube.Comments` (struct)
- `Google.YouTube.Comments.Interface` (protocol)
- `Google.YouTube.Error` (struct)
- `Google.YouTube.Failure` (enum)
- `Google.YouTube.Failure.Refusal` (struct)
- `Google.YouTube.Failure.Refusal.Body` (typealias)
- `Google.YouTube.Failure.Refusal.Buffer` (typealias)
- `Google.YouTube.Failure.Refusal.Failure` (typealias)
- `Google.YouTube.Failure.Refusal.Input` (typealias)
- `Google.YouTube.Failure.Refusal.Output` (typealias)
- `Google.YouTube.List` (struct)
- `Google.YouTube.Thumbnail` (struct)
- `Google.YouTube.Thumbnail.Details` (struct)
- `Google.YouTube.Thumbnails` (struct)
- `Google.YouTube.Thumbnails.Interface` (protocol)
- `Google.YouTube.Upload` (struct)
- `Google.YouTube.Upload.Bytes` (struct)
- `Google.YouTube.Upload.Bytes.Buffer` (typealias)
- `Google.YouTube.Upload.Bytes.Failure` (typealias)
- `Google.YouTube.Upload.Bytes.Input` (typealias)
- `Google.YouTube.Upload.Bytes.Output` (typealias)
- `Google.YouTube.Upload.Progress` (enum)
- `Google.YouTube.Upload.Progress.Reply` (struct)
- `Google.YouTube.Upload.Progress.Reply.Body` (typealias)
- `Google.YouTube.Upload.Progress.Reply.Buffer` (typealias)
- `Google.YouTube.Upload.Progress.Reply.Failure` (typealias)
- `Google.YouTube.Upload.Progress.Reply.Input` (typealias)
- `Google.YouTube.Upload.Progress.Reply.Output` (typealias)
- `Google.YouTube.Upload.Range` (enum)
- `Google.YouTube.Upload.Reply` (struct)
- `Google.YouTube.Upload.Reply.Body` (typealias)
- `Google.YouTube.Upload.Reply.Buffer` (typealias)
- `Google.YouTube.Upload.Reply.Failure` (typealias)
- `Google.YouTube.Upload.Reply.Input` (typealias)
- `Google.YouTube.Upload.Reply.Output` (typealias)
- `Google.YouTube.Uploads` (struct)
- `Google.YouTube.Uploads.Interface` (protocol)
- `Google.YouTube.Video` (struct)
- `Google.YouTube.Video.Details` (struct)
- `Google.YouTube.Video.ID` (struct)
- `Google.YouTube.Video.Snippet` (struct)
- `Google.YouTube.Video.Status` (struct)
- `Google.YouTube.Video.Status.Privacy` (enum)
- `Google.YouTube.Video.Status.Upload` (enum)
- `Google.YouTube.Videos` (struct)
- `Google.YouTube.Videos.Interface` (protocol)

### Google_YouTube_Test_Support

- `Google.YouTube.API.Laws` (enum)
- `Google.YouTube.Holding` (class)

## Operations

### `Google.YouTube.Channels`

- `mine(access:)`: `GET /`

### `Google.YouTube.Comments`

- `list(_:)`: `GET /`

### `Google.YouTube.Thumbnails`

- `set(video:bytes:type:access:)`: `POST /`

### `Google.YouTube.Uploads`

- `start(_:size:type:access:)`: `POST /`
- `send(_:range:bytes:)`: `PUT /`

### `Google.YouTube.Videos`

- `retrieve(id:access:)`: `GET /`
- `update(_:access:)`: `PUT /`

## Laws

- `Google.YouTube.API.Laws.answers(_:_:at:as:)`
- `Google.YouTube.API.Laws.reads(_:)`
