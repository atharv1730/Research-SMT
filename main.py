# Our example: (x₁ OR NOT x₂) AND (x₂ OR x₃) AND (NOT x₁ OR NOT x₃)
formula = [[1, -2], [2, 3], [-1, -3]]

# An assignment maps each variable number to True/False
assignment = {1: True, 2: True, 3: False}


def evaluate_literal(literal: int, assignment: dict[int, bool]) -> bool:
    """Is this literal true under the given assignment?"""
    var = abs(literal)
    val = assignment[var]
    # Positive literal → value as-is. Negative literal → flip it.
    return val if literal > 0 else not val


def evaluate_clause(clause: list[int], assignment: dict[int, bool]) -> bool:
    """A clause is true if ANY literal in it is true (it's an OR)."""
    return any(evaluate_literal(lit, assignment) for lit in clause)


def evaluate_formula(formula: list[list[int]], assignment: dict[int, bool]) -> bool:
    """A formula is true if ALL clauses are true (it's an AND of ORs)."""
    return all(evaluate_clause(clause, assignment) for clause in formula)


# Try it
print("Formula: (x₁ ∨ ¬x₂) ∧ (x₂ ∨ x₃) ∧ (¬x₁ ∨ ¬x₃)")
print()

test_cases = [
    {1: True, 2: True, 3: False},
    {1: True, 2: False, 3: True},
    {1: False, 2: False, 3: False},
    {1: False, 2: True, 3: True},
]

for a in test_cases:
    result = evaluate_formula(formula, a)
    vals = ", ".join(f"x{k}={'T' if v else 'F'}" for k, v in sorted(a.items()))
    # Show each clause's result too
    clause_results = [evaluate_clause(c, a) for c in formula]
    clause_str = "  ".join(f"c{i+1}={'T' if r else 'F'}" for i, r in enumerate(clause_results))
    print(f"  {vals}  →  {clause_str}  →  {'SAT' if result else 'UNSAT'}")