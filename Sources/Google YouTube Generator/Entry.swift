#if Generator
    import Command
    import Google_Discovery_Command
    import OpenAPI_Interface_Command
    import Process
    import Process_Current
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
                    Command.write(error: "Error: \(error)")
                    Process.Exit.normal(1)
                }
            }
            await OpenAPI.Generator.Command.main()
        #else
            print("Run with --traits Generator.")
        #endif
    }
}
