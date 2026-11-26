# AI Power Boost — GitHub Copilot Instructions

## Context
Read `docs/ARCHITECTURE.md` for system design. Read `docs/CONVENTIONS.md` for coding standards. Check `memory/` for learned patterns and known mistakes.

## Standards
- TypeScript: strict mode, no `any`, functions ≤30 lines
- Python: type hints required, Google-style docstrings
- Feature-based folder structure, dependency injection
- DRY, KISS, YAGNI, Separation of Concerns

## Rules
- Always handle errors explicitly — never swallow exceptions
- Always validate inputs at system boundaries
- Always write tests for new logic
- Never use console.log in production
- Never hard-code secrets or configuration
- Never import entire libraries for one function
- Use meaningful variable names (no `x`, `temp`, `data`)
- Consider edge cases: null, empty, boundary, concurrent access

## Patterns
Check `memory/patterns.md` for proven solutions before inventing new ones.
Check `memory/mistakes.md` to avoid repeating known errors.
