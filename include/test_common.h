#pragma once
#include <cstdio>
#include <cstdlib>
#include <cmath>

#define HIP_CHECK(cmd) do { \
    hipError_t _e = (cmd); \
    if (_e != hipSuccess) { \
        std::printf("HIP error %s:%d: %s\n", __FILE__, __LINE__, hipGetErrorString(_e)); \
        std::exit(1); \
    } \
} while (0)

struct TestResult {
    const char* name;
    double max_abs_diff;
    int bad;
    int total;
};

inline void print_result(const TestResult& r) {
    std::printf("[%s] max_abs_diff = %.6g, bad = %d / %d\n",
                r.name, r.max_abs_diff, r.bad, r.total);
}
