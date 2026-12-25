import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageInfo: Hashable, Sendable, JSON.Coded {
        @Named("resultsPerPage")
        public var resultsPerPage: Int64?
        @Named("totalResults")
        public var totalResults: Int64?

        public init(resultsPerPage: Int64? = nil, totalResults: Int64? = nil) {
            self.resultsPerPage = resultsPerPage
            self.totalResults = totalResults
        }
    }
}
