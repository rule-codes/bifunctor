#if BifunctorMacro
    import SwiftSyntax
    import SwiftSyntaxBuilder
    import Algebra_Shape_Macro_Support

    enum Derivation {}

    extension Derivation {
        static func expansion(of declaration: some DeclGroupSyntax) -> [DeclSyntax] {
            // swift-linter:disable:next do throws for typed catch
            // REASON: Type.Syntax.Mapping.members has an untyped throws boundary.
            do {
                return try Algebra.Shape.Syntax.Mapping.members(
                    of: declaration,
                    method: "bimap",
                    parameters: [
                        .init("MappedFirst", forward: "first"),
                        .init("MappedSecond", forward: "second"),
                    ]
                )
            } catch {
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
