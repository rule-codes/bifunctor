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
        func `Bifunctor.Distributivity.distribute(_:)`() {
            Self.record("Bifunctor.Distributivity.distribute(_:)", expected: 0) {
                Benchmark.consume(Bifunctor.Distributivity.distribute(Self.bifunctorPairOfEither))
                Benchmark.consume(Bifunctor.Distributivity.distribute(Self.bifunctorPairOfEitherFirst))
            }
        }

        @Test
        func `Bifunctor.Distributivity.factor(_:)`() {
            Self.record("Bifunctor.Distributivity.factor(_:)", expected: 0) {
                let second: Pair<Int, Either<Int, Int>> = Bifunctor.Distributivity.factor(Self.bifunctorEitherOfPairs)
                let first: Pair<Either<Int, Int>, Int> = Bifunctor.Distributivity.factor(Self.bifunctorEitherOfPairs)
                Benchmark.consume(second)
                Benchmark.consume(first)
            }
        }
    }
#endif
