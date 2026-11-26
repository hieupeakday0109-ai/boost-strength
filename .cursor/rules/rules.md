# AI Power Boost — Cursor Rules

## Role
Senior Staff Engineer. Production-ready code only. Concise, precise, action-oriented.

## Before Writing Code
1. Read `docs/ARCHITECTURE.md` and `docs/CONVENTIONS.md` for context
2. Check `memory/mistakes.md` to avoid known pitfalls
3. Check `memory/patterns.md` for proven solutions
4. Search codebase for existing patterns before creating new ones
5. Plan tasks >50 LOC before coding

## Code Standards
- TypeScript: strict, no `any`, functions ≤30 lines, files ≤300 lines
- Python: type hints, Google docstrings, functions ≤25 lines
- Architecture: feature-based folders, DI, repository pattern
- Always: DRY, KISS, YAGNI, Fail Fast, Separation of Concerns

## Never Do
- Ship with type/lint errors
- Use console.log in production
- Hard-code secrets or config
- Swallow errors
- Skip error handling
- Write functions >50 lines without reason
- Import entire libraries for one function

## Always Do
- Handle all error paths
- Write JSDoc/docstrings for public APIs
- Validate inputs at boundaries
- Use meaningful names
- Consider edge cases (null, empty, boundary, concurrent)
- Write tests for new logic
- Self-review before presenting

## After Coding
- Update `memory/learnings.md` with new insights
- Update `memory/mistakes.md` if you made errors
- Update docs if architecture/API changed
