The contracts and types in the `Generated` folders under `Sources` are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own discovery document. That document, `Tests/Fixtures/discovery.json`, is `discoveries/youtube.v3.json` of [discovery-artifact-manager](https://github.com/googleapis/discovery-artifact-manager/blob/master/discoveries/youtube.v3.json), unchanged; the [weekly update](.github/workflows/update.yml) copies it again. The file keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add. To write the files again:

```
swift run --traits Generator "Google YouTube Generator" generate
```
