#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bifunctor
    import Either
    import Pair
    import Testing

    extension Allocations {
        static let bifunctorPairOfEither: Pair<Int, Either<Int, Int>> = Pair(1, .right(2))
        static let bifunctorPairOfEitherFirst: Pair<Either<Int, Int>, Int> = Pair(.left(1), 2)
        static let bifunctorEitherOfPairs: Either<Pair<Int, Int>, Pair<Int, Int>> = .right(Pair(1, 2))

        @Test
        func `Bifunctor.Distributivity.distribute(_: Pair<A, Either<B, C>>)`() {
            Self.record("Bifunctor.Distributivity.distribute(_: Pair<A, Either<B, C>>)", expected: 0) {
                Benchmark.consume(Bifunctor.Distributivity.distribute(Self.bifunctorPairOfEither))
            }
        }

        @Test
        func `Bifunctor.Distributivity.distribute(_: Pair<Either<A, B>, C>)`() {
            Self.record("Bifunctor.Distributivity.distribute(_: Pair<Either<A, B>, C>)", expected: 0) {
                Benchmark.consume(Bifunctor.Distributivity.distribute(Self.bifunctorPairOfEitherFirst))
            }
        }

        @Test
        func `Bifunctor.Distributivity.factor(_: Either<Pair<A, B>, Pair<A, C>>)`() {
            Self.record("Bifunctor.Distributivity.factor(_: Either<Pair<A, B>, Pair<A, C>>)", expected: 0) {
                let second: Pair<Int, Either<Int, Int>> = Bifunctor.Distributivity.factor(Self.bifunctorEitherOfPairs)
                Benchmark.consume(second)
            }
        }

        @Test
        func `Bifunctor.Distributivity.factor(_: Either<Pair<A, C>, Pair<B, C>>)`() {
            Self.record("Bifunctor.Distributivity.factor(_: Either<Pair<A, C>, Pair<B, C>>)", expected: 0) {
                let first: Pair<Either<Int, Int>, Int> = Bifunctor.Distributivity.factor(Self.bifunctorEitherOfPairs)
                Benchmark.consume(first)
            }
        }
    }
#endif
