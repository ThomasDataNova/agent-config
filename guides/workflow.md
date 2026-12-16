# Engineering workflow

Use enough process to reduce risk, not ceremony for its own sake.

1. **Understand the outcome.** Identify the requested behavior, constraints, and how success can be observed. Inspect the relevant implementation, tests, and project instructions; find existing patterns before inventing new ones.
2. **Choose the right amount of alignment.** Make a small, well-specified change directly. For broad, cross-cutting, or underspecified work, agree on scope and approach first. Ask only questions whose answers materially affect the design or result.
3. **Use a durable specification when it earns its keep.** For larger features or multi-stage work, capture requirements, exclusions, acceptance criteria, and technical decisions in the project's existing spec format. Do not create a spec or plan file for a trivial task.
4. **Work in small slices.** Implement a coherent behavior at a time, keeping changes reviewable and validating feedback before expanding scope. Revisit the plan when evidence contradicts an assumption.
5. **Verify the actual behavior.** Use the repository's relevant checks and inspect the final diff against the request. Passing a check is evidence, not proof that the feature is correct.
6. **Leave durable knowledge in the right place.** Record lasting project decisions in project documentation; do not rely on session history or copy transient details into global guidance.

Keep the user in control of product, architecture, and irreversible decisions. Surface assumptions and blockers rather than silently turning them into requirements.
