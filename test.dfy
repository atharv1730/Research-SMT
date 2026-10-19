method safeDivide(a: int, b:int) returns (result: int)
    requires b != 0
    ensures result == a / b
{
    result := a / b;
}

// Calling the method to test div by 0 condition
method TestSafeDivide() returns (result: int)
{
    result := safeDivide(10, 3);
}