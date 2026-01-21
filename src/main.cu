#include "test_common.h"

TestResult run_test_mfma_f32_32x32x2f32();
TestResult run_test_mfma_f32_32x32x8f16();

int main() {
    int failed = 0;

    {
        TestResult r = run_test_mfma_f32_32x32x2f32();
        print_result(r);
        if (r.bad) failed++;
    }
    {
        TestResult r = run_test_mfma_f32_32x32x8f16();
        print_result(r);
        if (r.bad) failed++;
    }

    if (failed) {
        std::printf("FAILED: %d test(s)\n", failed);
        return 2;
    }
    std::printf("ALL TESTS PASSED\n");
    return 0;
}
