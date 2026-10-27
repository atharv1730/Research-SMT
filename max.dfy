// Finding the larger of 2 integers

method Max(n1: int, n2: int) returns (result:int)
    ensures result >= n1
    ensures result >= n2
    ensures result == n1 || result == n2
{
    result := if n1 > n2 then n1 else n2;
}