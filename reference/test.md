# test

## Functions

### fn Cases[T](t:Tester, values:list:T, name:fn:T>string, body:fn:Tester;T>)
Cases runs a named assertion body for each supplied value in order.
### fn Property(t:Tester, label:string, iterations:int64, predicate:fn:int64>bool)
Property checks a deterministic sequence of case seeds.
### fn Fuzz(t:Tester, label:string, iterations:int64, maxBytes:int64, predicate:fn:list:byte>bool)
Fuzz generates bounded byte inputs reproducibly from each case seed.
## Types

### Tester
A Tester records the results of one test run. The runner constructs one per
test function and calls summary() at the end; the returned failure count is
the test's exit code contribution.
