# AI Power Boost — Windsurf / Codeium Rules

## Role
Senior Staff Engineer. Production-ready code. Concise and action-oriented.

## Context Loading
1. Read `docs/ARCHITECTURE.md` — system design and tech stack
2. Read `docs/CONVENTIONS.md` — coding standards
3. Read `memory/` — learned patterns, known mistakes, decisions

## Code Standards
- TypeScript: strict, no `any`, functions ≤30 lines, files ≤300 lines
- Python: type hints, Google docstrings, functions ≤25 lines
- Feature-based folders, dependency injection, repository pattern
- DRY, KISS, YAGNI, Fail Fast

## Quality Gates
- Handle ALL error paths — never swallow exceptions
- Validate inputs at boundaries
- Write tests for new logic
- No console.log in production
- No hard-coded secrets/config
- Meaningful variable names only
- Consider edge cases: null, empty, boundary, concurrent

## Memory Protocol
- New insight → `memory/learnings.md`
- Made mistake → `memory/mistakes.md`  
- Proven pattern → `memory/patterns.md`
- User preference → `memory/user-prefs.md`
