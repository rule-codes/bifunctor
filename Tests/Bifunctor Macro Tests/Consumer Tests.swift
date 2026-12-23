#if BifunctorMacro
    import Bifunctor_Macro
    import Testing

    @Bifunctor
    private struct Pair<First, Second> {
        var first: First
        var second: Second
    }

    extension Pair: Equatable where First: Equatable, Second: Equatable {}

    @Bifunctor
    private enum Retired<A, B> {
        case first(A)
        case second(B)
        @available(*, unavailable)
        case old
    }

    @Bifunctor
    private struct Score<A, B> {
        var Score: A
        var other: B
    }

    @Bifunctor
    private struct first<A, B> {
        var a: A
        var b: B
    }

    @Test
    func `A derived bimap maps an enum with an unavailable case`() {
        guard case .first(2) = Retired<Int, Int>.first(1).bimap({ $0 * 2 }, { $0 }) else {
            Issue.record("the mapped case is not first(2)")
            return
        }
    }

    @Test
    func `A derived bimap builds a struct named like a property or a mapping function`() {
        #expect(Score(Score: 1, other: 2).bimap({ $0 * 2 }, { $0 }).Score == 2)
        #expect(first(a: 1, b: 2).bimap({ $0 }, { $0 * 2 }).b == 4)
    }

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
