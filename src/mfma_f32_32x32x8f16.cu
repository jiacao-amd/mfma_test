#include <hip/hip_runtime.h>
#include <hip/hip_ext_ocp.h>
#include <hip/hip_fp16.h>

#include <vector>
#include <cmath>
#include <cstdio>

#include "test_common.h"

#define HIP_CHECK(cmd) do { \
    hipError_t _e = (cmd); \
    if (_e != hipSuccess) { \
        std::printf("HIP error %s:%d: %s\n", __FILE__, __LINE__, hipGetErrorString(_e)); \
        std::exit(1); \
    } \
} while (0)

using fp16_t = __amd_fp16_storage_t;
using fp16x4_t = __attribute__((vector_size(4 * sizeof(fp16_t)))) fp16_t;
using fp32x16_t = __attribute__((vector_size(16 * sizeof(float)))) float;

__global__ void
mfma_fp32_32x32x8_fp16(const fp16_t* A, const fp16_t* B, float* C) {
    fp16x4_t a_reg;
    fp16x4_t b_reg;
    fp32x16_t c_reg{};

    const fp16_t* ldg_a_ptr = A + (threadIdx.x % 32) * 8 + (threadIdx.x / 32) * 2;
    const fp16_t* ldg_b_ptr = B + threadIdx.x % 32 + 32 * 2 * (threadIdx.x / 32);

    for (int i=0; i < 2; i++) {
        for (int j=0; j < 2; j++) {
            a_reg[i*2 + j] = *(ldg_a_ptr + i * 4 + j);
        }
    }

    for (int i=0; i < 2; i++) {
        for (int j=0; j < 2; j++) {
            b_reg[i*2 + j] = *(ldg_b_ptr + 32 * j + i * 32 * 4);
        }
    }

    c_reg = __builtin_amdgcn_mfma_f32_32x32x8f16(a_reg, b_reg, c_reg, 0, 0, 0);

    for (int i = 0; i < 4; i++) {
        C[threadIdx.x % 32 + (threadIdx.x / 32) * 4 * 32 + i * 32 * 8]          = c_reg[i * 4];
        C[threadIdx.x % 32 + (threadIdx.x / 32) * 4 * 32 + 32 * 1 + i * 32 * 8] = c_reg[i * 4 + 1];
        C[threadIdx.x % 32 + (threadIdx.x / 32) * 4 * 32 + 32 * 2 + i * 32 * 8] = c_reg[i * 4 + 2];
        C[threadIdx.x % 32 + (threadIdx.x / 32) * 4 * 32 + 32 * 3 + i * 32 * 8] = c_reg[i * 4 + 3];
    }
}

static void cpu_gemm_32x32x8(const fp16_t* A, const fp16_t* B, float* C) {
    // A: [32,8] row-major; B: [8,32] row-major; C: [32,32] row-major
    for (int m = 0; m < 32; m++) {
        for (int n = 0; n < 32; n++) {
            float acc = 0.0f;
            for (int k = 0; k < 8; k++) {
                acc += static_cast<float>(A[m * 8 + k]) * static_cast<float>(B[k * 32 + n]);
            }
            C[m * 32 + n] = acc;
        }
    }
}

TestResult run_test_mfma_f32_32x32x8f16() {
    TestResult r{};
    r.name = "mfma_f32_32x32x8f16";
    r.total = 32 * 32;

    std::vector<fp16_t> hA(32 * 8);
    std::vector<fp16_t> hB(8 * 32);
    std::vector<float> hC(32 * 32, 0.0f);
    std::vector<float> hRef(32 * 32, 0.0f);

    for (int i = 0; i < (int)hA.size(); i++) hA[i] = static_cast<fp16_t>(((i % 7) - 3) * 0.25f);
    for (int i = 0; i < (int)hB.size(); i++) hB[i] = static_cast<fp16_t>(((i % 5) - 2) * 0.5f);

    cpu_gemm_32x32x8(hA.data(), hB.data(), hRef.data());

    fp16_t *dA = nullptr, *dB = nullptr;
    float *dC = nullptr;
    HIP_CHECK(hipMalloc(&dA, hA.size() * sizeof(fp16_t)));
    HIP_CHECK(hipMalloc(&dB, hB.size() * sizeof(fp16_t)));
    HIP_CHECK(hipMalloc(&dC, hC.size() * sizeof(float)));

    HIP_CHECK(hipMemcpy(dA, hA.data(), hA.size() * sizeof(fp16_t), hipMemcpyHostToDevice));
    HIP_CHECK(hipMemcpy(dB, hB.data(), hB.size() * sizeof(fp16_t), hipMemcpyHostToDevice));
    HIP_CHECK(hipMemset(dC, 0, hC.size() * sizeof(float)));

    dim3 block(64);
    dim3 grid(1);
    hipLaunchKernelGGL(mfma_fp32_32x32x8_fp16, grid, block, 0, 0, dA, dB, dC);
    HIP_CHECK(hipDeviceSynchronize());

    HIP_CHECK(hipMemcpy(hC.data(), dC, hC.size() * sizeof(float), hipMemcpyDeviceToHost));

    double max_abs = 0.0;
    int bad = 0;
    for (int i = 0; i < 32 * 32; i++) {
        double diff = std::fabs((double)hC[i] - (double)hRef[i]);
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
