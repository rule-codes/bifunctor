#if BifunctorMacro
    import Bifunctor_Macro_Plugin
    import SwiftSyntax
    import SwiftSyntaxBuilder
    import SwiftSyntaxMacroExpansion
    import Testing

    enum `Macro Tests` {}

    extension `Macro Tests` {
        @Suite struct Test {
            @Suite struct `Edge Case` {}
        }
    }

    extension `Macro Tests`.Test.`Edge Case` {

        @Test(arguments: [
            "struct Box<A> { var value: A }",
            "enum Choice<A> { case value(A) }",
        ])
        func `a struct or enum that cannot be derived expands to an #error that starts with @Bifunctor`(
            source: String
        ) throws {
            let declaration = try #require(
                DeclSyntax(stringLiteral: source).asProtocol((any DeclGroupSyntax).self)
            )
            let members = try Macro.expansion(
                of: AttributeSyntax(stringLiteral: "@Bifunctor"),
                providingMembersOf: declaration,
                conformingTo: [],
                in: BasicMacroExpansionContext()
            )
            let expansion = try #require(members.first?.as(MacroExpansionDeclSyntax.self))
            #expect(members.count == 1)
            #expect(expansion.macroName.text == "error")
            #expect(expansion.arguments.first?.expression.trimmedDescription.hasPrefix("\"@Bifunctor") == true)
        }
    }
#endif
