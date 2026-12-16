# Codebase design

- Let the repository's existing architecture and domain language lead. Search for comparable features and extend their established seams before adding new patterns.
- Organize code around cohesive capabilities and clear ownership. Prefer a small, understandable public interface over many shallow modules with tangled dependencies.
- Keep implementation behind stable contracts where that makes behavior easier to test, replace, or reason about. Tests should protect the contract, not freeze incidental internals.
- Prefer the simplest design that meets stated needs. Avoid speculative abstractions, pass-through layers, unnecessary configurability, and unrelated refactors.
- Improve navigability as part of the change when practical: use consistent names, colocate closely related behavior, and make important boundaries discoverable.
- Treat architecture as a human decision when trade-offs are significant. Explain options and consequences instead of making a large structural choice by default.
