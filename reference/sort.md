# sort

## Functions

### fn RadixSort[T:integer](xs:list:T)
RadixSort stably sorts integers in place.
### fn CountingSort[T:integer](xs:list:T)
CountingSort stably sorts integers in place. Broad value ranges use radix
sort instead.
### fn QuickSort[T](xs:list:T, less:fn:T;T>bool)
QuickSort sorts xs in place using quicksort and less. It is not stable and
has quadratic worst-case time when the input repeatedly defeats partitioning.
### fn TimSort[T](xs:list:T, less:fn:T;T>bool)
TimSort stably sorts xs in place using adaptive natural runs and less. It
uses O(n) auxiliary storage and is especially effective on partly ordered
input.
### fn IntroSort[T](xs:list:T, less:fn:T;T>bool)
IntroSort sorts xs in place using introsort and less. It is not stable and
combines quicksort's usual speed with heapsort's O(n log n) worst case.
### fn MergeSort[T](xs:list:T, less:fn:T;T>bool)
MergeSort stably sorts xs in place using bottom-up mergesort and less. It
uses O(n) auxiliary storage and has O(n log n) worst-case time.
### fn InsertionSort[T](xs:list:T, less:fn:T;T>bool)
InsertionSort stably sorts xs in place using insertion sort and less. It
is intended for small or nearly ordered inputs.
### fn HeapSort[T](xs:list:T, less:fn:T;T>bool)
HeapSort sorts xs in place using heapsort and less. It is not stable and
uses O(1) auxiliary storage with O(n log n) worst-case time.
### fn Sort[T](xs:list:T)
Sort stably sorts xs in ascending order in place using TimSort. It is the
general-purpose default for ordered values, including strings. For integer
data, prefer RadixSort when values span a broad range and CountingSort when
the value range is small and dense. Floats and custom records should use a
comparison algorithm when they need an explicit ordering.
### fn Sorted[T](xs:list:T) list:T
Sorted returns a new list with the elements of xs in ascending order,
leaving xs unchanged. The result has the same stable ordering as Sort.
