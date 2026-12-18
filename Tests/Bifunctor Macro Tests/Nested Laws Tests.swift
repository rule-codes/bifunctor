#if BifunctorMacro
    import Bifunctor_Macro
    import Testing

    @Bifunctor private enum Choice<A, B> {
        case left([A?])
        case right([B])
        case empty
    }
    extension Choice: Equatable where A: Equatable, B: Equatable {}

    @Test
    func `A derived bimap reaches the type parameters inside nested containers and carries payload-free cases over unchanged`() {
        #expect(Choice<Int, Int>.left([1, nil, 2]).bimap({ $0 + 1 }, { $0 * 2 }) == .left([2, nil, 3]))
        #expect(Choice<Int, Int>.right([3, 4]).bimap({ $0 + 1 }, { $0 * 2 }) == .right([6, 8]))
        #expect(Choice<Int, Int>.empty.bimap({ $0 + 1 }, { $0 * 2 }) == .empty)
    }

    @Test
    func `A derived bimap of a sum type preserves identity and composes per side`() {
        let values: [Choice<Int, Int>] = [.left([1, nil, 2]), .right([3, 4]), .empty]
        for value in values {
            #expect(value.bimap({ $0 }, { $0 }) == value)
            #expect(
                value.bimap({ $0 + 1 }, { $0 }).bimap({ $0 }, { $0 * 2 })
                    == value.bimap({ $0 + 1 }, { $0 * 2 })
            )
        }
    }
#endif
