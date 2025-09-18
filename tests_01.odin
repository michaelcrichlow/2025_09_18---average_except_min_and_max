package test

import "core:fmt"
print :: fmt.println

main :: proc() {
    print(average_except_min_and_max([]int{4000,3000,1000,2000}))
    print(average_except_min_and_max([]int{1000,2000,3000}))

}

average_except_min_and_max :: proc(l: []int) -> int {
    _min  := min_iterable(l[:])
    _max  := max_iterable(l[:])
    _len  := len(l) - 2
    total := sum_iterable(l[:])

    return (total - (_min + _max)) / _len
}

/*
PYTHON:

class Solution:
    def average(self, salary: List[int]) -> float:
        if len(salary) < 3:
            raise ValueError("List must contain at least 3 elements")

        _min = min(salary)
        _max = max(salary)
        _len = len(salary) - 2
        total = sum(salary)

        return (total - (_min + _max)) / _len

*/
