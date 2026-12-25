#if Generator
    import Google_Discovery_Command
    import OpenAPI_Interface_Command
#endif

@main enum Entry {
}

extension Entry {
    static func main() async {
        #if Generator
            if CommandLine.arguments.contains("generate") {
                var discovery = Google.Discovery.Command()
                do throws(Google.Discovery.Command.Failure) {
                    try await discovery.run()
                } catch {
                    fatalError("\(error)")
                }
            }
            await OpenAPI.Generator.Command.main()
        #else
            print("Run with --traits Generator.")
        #endif
    }
}
