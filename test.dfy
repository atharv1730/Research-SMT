// Loop invariants

// Sum of first n natural numebers

method Sum(n: int) returns (result: int)
    requires n >= 0
    ensures result == n * (n + 1) / 2
{
    result := 0;
    var i := 0;
    while i < n
        invariant 0 <= i <= n;
        invariant result == i * (i + 1) / 2
        {
            i := i + 1;
            result := result + i;
        }
}