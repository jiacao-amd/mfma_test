#include <hip/hip_runtime.h>
#include <hip/hip_ext_ocp.h>

#include <vector>
#include <cmath>
#include <cstdio>

#include "test_common.h"

using fp8_t = __amd_fp8_storage_t;
using fp8x32_t = __attribute__((vector_size(32 * sizeof(fp8_t)))) fp8_t;
using fp32x16_t = __attribute__((vector_size(16 * sizeof(float)))) float;

__global__ void
mfma_f32_32x32x64_f8f8(const fp8_t* A, const fp8_t* B, float* C) {
    fp8x32_t a_reg;
    fp8x32_t b_reg;
    fp32x16_t c_reg{};

    const fp8_t* ldg_a = A + (threadIdx.x % 32) * 64 + (threadIdx.x / 32) * 16;
    for (int i = 0; i < 2; i++) {
        for (int j = 0; j < 16; j++) {
            a_reg[i * 16 + j] = *(ldg_a + i * 32 + j);
        }
    }

    const fp8_t* ldg_b = B + threadIdx.x % 32 + 32 * 16 * (threadIdx.x / 32);

    for (int i = 0; i < 2; i++) {
        for (int j = 0; j < 16; j++) {
            b_reg[i * 16 + j] = *(ldg_b + 32 * j + i * 32 * 32);
        }
    }

    uint8_t scale_a = 127;
    uint8_t scale_b = 127;

    c_reg = __builtin_amdgcn_mfma_scale_f32_32x32x64_f8f6f4(a_reg, b_reg, c_reg, 0, 0, 0, scale_a, 0, scale_b);

    for (int i = 0; i < 4; i++) {
        C[threadIdx.x % 32 + (threadIdx.x / 32) * 4 * 32 + i * 32 * 8]          = c_reg[i * 4];
        C[threadIdx.x % 32 + (threadIdx.x / 32) * 4 * 32 + 32 * 1 + i * 32 * 8] = c_reg[i * 4 + 1];
        C[threadIdx.x % 32 + (threadIdx.x / 32) * 4 * 32 + 32 * 2 + i * 32 * 8] = c_reg[i * 4 + 2];
        C[threadIdx.x % 32 + (threadIdx.x / 32) * 4 * 32 + 32 * 3 + i * 32 * 8] = c_reg[i * 4 + 3];
    }
}

TestResult run_test_mfma_f32_32x32x64_f8f8() {
    TestResult r{};
    r.name = "mfma_f32_32x32x64_f8f8";
    r.total = 32 * 32;

    std::vector<fp8_t> hA(32 * 64);
    std::vector<fp8_t> hB(64 * 32);
    std::vector<float> hC(32 * 32, 0.0f);

    std::fill(hA.begin(), hA.end(), 0);
    std::fill(hB.begin(), hB.end(), 0);

    fp8_t* dA = nullptr;
    fp8_t* dB = nullptr;
    float* dC = nullptr;
    HIP_CHECK(hipMalloc(&dA, hA.size() * sizeof(fp8_t)));
    HIP_CHECK(hipMalloc(&dB, hB.size() * sizeof(fp8_t)));
    HIP_CHECK(hipMalloc(&dC, hC.size() * sizeof(float)));

    HIP_CHECK(hipMemcpy(dA, hA.data(), hA.size() * sizeof(fp8_t), hipMemcpyHostToDevice));
    HIP_CHECK(hipMemcpy(dB, hB.data(), hB.size() * sizeof(fp8_t), hipMemcpyHostToDevice));
    HIP_CHECK(hipMemset(dC, 0, hC.size() * sizeof(float)));

    dim3 block(64);
    dim3 grid(1);
    hipLaunchKernelGGL(mfma_f32_32x32x64_f8f8, grid, block, 0, 0, dA, dB, dC);
    HIP_CHECK(hipDeviceSynchronize());

    HIP_CHECK(hipMemcpy(hC.data(), dC, hC.size() * sizeof(float), hipMemcpyDeviceToHost));

    double max_abs = 0.0;
    int bad = 0;
    for (int i = 0; i < 32 * 32; i++) {
        double diff = std::fabs((double)hC[i]);
        if (diff > max_abs) max_abs = diff;
        if (diff > 1e-3) bad++;
    }

    r.max_abs_diff = max_abs;
    r.bad = bad;

    HIP_CHECK(hipFree(dA));
    HIP_CHECK(hipFree(dB));
    HIP_CHECK(hipFree(dC));
    return r;
}
