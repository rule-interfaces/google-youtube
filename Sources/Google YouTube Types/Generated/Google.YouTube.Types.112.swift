import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageInfo: Hashable, Sendable, JSON.Coded {
        @Named("resultsPerPage")
        public var resultsPerPage: Int32?
        @Named("totalResults")
        public var totalResults: Int32?

        public init(resultsPerPage: Int32? = nil, totalResults: Int32? = nil) {
            self.resultsPerPage = resultsPerPage
            self.totalResults = totalResults
        }
    }
}
