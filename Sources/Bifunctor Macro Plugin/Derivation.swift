#if BifunctorMacro
    import SwiftSyntax
    import SwiftSyntaxBuilder
    import Algebra_Shape_Syntax

    enum Derivation {}

    extension Derivation {
        static func expansion(of declaration: some DeclGroupSyntax) -> [DeclSyntax] {
            let result = Result {
                try Algebra.Shape.Syntax.Mapping.members(
                    of: declaration,
                    method: "bimap",
                    parameters: [
                        .init("MappedFirst", forward: "first"),
                        .init("MappedSecond", forward: "second"),
                    ]
                )
            }
            switch result {
            case .success(let members):
                return members

            case .failure(let error):
                return [
                    DeclSyntax(
                        stringLiteral:
                            "#error(\(String(reflecting: "@Bifunctor " + String(describing: error))))"
                    )
                ]
            }
        }
    }
#endif
