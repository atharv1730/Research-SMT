// Verification of factorial function

// First creating the factorial function
function factorial(n: int): int
    requires n >= 0
{
    if n == 0 then 1 else n * factorial(n - 1)
}

method FactorialTest(n: int) returns (result: int)
    requires n >= 0
    ensures result == factorial(n)
{
    result := 1;
    var i := 0;
    while i < n
        invariant 0 <= i <= n
        invariant result == factorial(i)
    {
        i := i + 1;
        result := result * i;
    }
}