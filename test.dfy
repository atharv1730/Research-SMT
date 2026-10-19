method Double (x: int) returns (r: int)
    ensures r == x * 2
{
    r := x + x + 1;
}