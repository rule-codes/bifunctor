#if BifunctorMacro
    import Bifunctor_Macro
    import Testing

    @Bifunctor
    private struct Pair<First, Second> {
        var first: First
        var second: Second
    }

    extension Pair: Equatable where First: Equatable, Second: Equatable {}

    @Test
    func `A derived bimap preserves identity: mapping both parameters with the identity returns an equal value`() {
        let pair = Pair(first: 21, second: "Blob")

        #expect(pair.bimap({ $0 }, { $0 }) == pair)
    }

    @Test
    func `A derived bimap composes per side: mapping the first parameter and then the second equals mapping both in one call`() {
        let pair = Pair(first: 21, second: "Blob")

        #expect(pair.bimap({ $0 * 2 }, { $0 }).bimap({ $0 }, { $0.count }) == pair.bimap({ $0 * 2 }, { $0.count }))
        #expect(pair.bimap({ $0 * 2 }, { $0.count }) == Pair(first: 42, second: 4))
    }
#endif
