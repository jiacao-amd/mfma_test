
# __CLANG_OFFLOAD_BUNDLE____START__ hip-amdgcn-amd-amdhsa--gfx942
	.amdgcn_target "amdgcn-amd-amdhsa--gfx942"
	.amdhsa_code_object_version 6
	.text
	.protected	_Z22mfma_fp32_32x32x2_fp32PKfS0_Pf ; -- Begin function _Z22mfma_fp32_32x32x2_fp32PKfS0_Pf
	.globl	_Z22mfma_fp32_32x32x2_fp32PKfS0_Pf
	.p2align	8
	.type	_Z22mfma_fp32_32x32x2_fp32PKfS0_Pf,@function
_Z22mfma_fp32_32x32x2_fp32PKfS0_Pf:     ; @_Z22mfma_fp32_32x32x2_fp32PKfS0_Pf
; %bb.0:
	s_load_dwordx4 s[4:7], s[0:1], 0x0
	s_load_dwordx2 s[2:3], s[0:1], 0x10
	v_lshrrev_b32_e32 v1, 3, v0
	v_and_b32_e32 v2, 0x7c, v1
	v_mov_b32_e32 v3, 0
	v_lshlrev_b32_e32 v1, 3, v0
	s_waitcnt lgkmcnt(0)
	v_lshl_add_u64 v[4:5], s[4:5], 0, v[2:3]
	v_and_b32_e32 v2, 0xf8, v1
	v_lshl_add_u64 v[4:5], v[4:5], 0, v[2:3]
	v_and_b32_e32 v1, 31, v0
	v_lshlrev_b32_e32 v2, 2, v1
	global_load_dword v4, v[4:5], off
	v_lshl_add_u64 v[6:7], s[6:7], 0, v[2:3]
	v_and_b32_e32 v2, 0x3e0, v0
	v_lshlrev_b32_e32 v2, 2, v2
	v_lshl_add_u64 v[2:3], v[6:7], 0, v[2:3]
	global_load_dword v2, v[2:3], off
	s_movk_i32 s0, 0xf80
	v_lshlrev_b32_e32 v0, 2, v0
	v_and_or_b32 v0, v0, s0, v1
	v_lshlrev_b32_e32 v16, 2, v0
	s_waitcnt vmcnt(0)
	v_mfma_f32_32x32x2_f32 v[0:15], v4, v2, 0
	s_nop 7
	s_nop 7
	s_nop 1
	global_store_dword v16, v0, s[2:3]
	global_store_dword v16, v1, s[2:3] offset:128
	global_store_dword v16, v2, s[2:3] offset:256
	global_store_dword v16, v3, s[2:3] offset:384
	global_store_dword v16, v4, s[2:3] offset:1024
	global_store_dword v16, v5, s[2:3] offset:1152
	global_store_dword v16, v6, s[2:3] offset:1280
	global_store_dword v16, v7, s[2:3] offset:1408
	global_store_dword v16, v8, s[2:3] offset:2048
	global_store_dword v16, v9, s[2:3] offset:2176
	global_store_dword v16, v10, s[2:3] offset:2304
	global_store_dword v16, v11, s[2:3] offset:2432
	global_store_dword v16, v12, s[2:3] offset:3072
	global_store_dword v16, v13, s[2:3] offset:3200
	global_store_dword v16, v14, s[2:3] offset:3328
	global_store_dword v16, v15, s[2:3] offset:3456
	s_endpgm
	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
	.amdhsa_kernel _Z22mfma_fp32_32x32x2_fp32PKfS0_Pf
		.amdhsa_group_segment_fixed_size 0
		.amdhsa_private_segment_fixed_size 0
		.amdhsa_kernarg_size 24
		.amdhsa_user_sgpr_count 2
		.amdhsa_user_sgpr_dispatch_ptr 0
		.amdhsa_user_sgpr_queue_ptr 0
		.amdhsa_user_sgpr_kernarg_segment_ptr 1
		.amdhsa_user_sgpr_dispatch_id 0
		.amdhsa_user_sgpr_kernarg_preload_length 0
		.amdhsa_user_sgpr_kernarg_preload_offset 0
		.amdhsa_user_sgpr_private_segment_size 0
		.amdhsa_uses_dynamic_stack 0
		.amdhsa_enable_private_segment 0
		.amdhsa_system_sgpr_workgroup_id_x 1
		.amdhsa_system_sgpr_workgroup_id_y 0
		.amdhsa_system_sgpr_workgroup_id_z 0
		.amdhsa_system_sgpr_workgroup_info 0
		.amdhsa_system_vgpr_workitem_id 0
		.amdhsa_next_free_vgpr 17
		.amdhsa_next_free_sgpr 8
		.amdhsa_accum_offset 20
		.amdhsa_reserve_vcc 0
		.amdhsa_float_round_mode_32 0
		.amdhsa_float_round_mode_16_64 0
		.amdhsa_float_denorm_mode_32 3
		.amdhsa_float_denorm_mode_16_64 3
		.amdhsa_dx10_clamp 1
		.amdhsa_ieee_mode 1
		.amdhsa_fp16_overflow 0
		.amdhsa_tg_split 0
		.amdhsa_exception_fp_ieee_invalid_op 0
		.amdhsa_exception_fp_denorm_src 0
		.amdhsa_exception_fp_ieee_div_zero 0
		.amdhsa_exception_fp_ieee_overflow 0
		.amdhsa_exception_fp_ieee_underflow 0
		.amdhsa_exception_fp_ieee_inexact 0
		.amdhsa_exception_int_div_zero 0
	.end_amdhsa_kernel
	.text
.Lfunc_end0:
	.size	_Z22mfma_fp32_32x32x2_fp32PKfS0_Pf, .Lfunc_end0-_Z22mfma_fp32_32x32x2_fp32PKfS0_Pf
                                        ; -- End function
	.set _Z22mfma_fp32_32x32x2_fp32PKfS0_Pf.num_vgpr, 17
	.set _Z22mfma_fp32_32x32x2_fp32PKfS0_Pf.num_agpr, 0
	.set _Z22mfma_fp32_32x32x2_fp32PKfS0_Pf.numbered_sgpr, 8
	.set _Z22mfma_fp32_32x32x2_fp32PKfS0_Pf.private_seg_size, 0
	.set _Z22mfma_fp32_32x32x2_fp32PKfS0_Pf.uses_vcc, 0
	.set _Z22mfma_fp32_32x32x2_fp32PKfS0_Pf.uses_flat_scratch, 0
	.set _Z22mfma_fp32_32x32x2_fp32PKfS0_Pf.has_dyn_sized_stack, 0
	.set _Z22mfma_fp32_32x32x2_fp32PKfS0_Pf.has_recursion, 0
	.set _Z22mfma_fp32_32x32x2_fp32PKfS0_Pf.has_indirect_call, 0
	.section	.AMDGPU.csdata,"",@progbits
; Kernel info:
; codeLenInByte = 292
; TotalNumSgprs: 14
; NumVgprs: 17
; NumAgprs: 0
; TotalNumVgprs: 17
; ScratchSize: 0
; MemoryBound: 0
; FloatMode: 240
; IeeeMode: 1
; LDSByteSize: 0 bytes/workgroup (compile time only)
; SGPRBlocks: 1
; VGPRBlocks: 2
; NumSGPRsForWavesPerEU: 14
; NumVGPRsForWavesPerEU: 17
; AccumOffset: 20
; Occupancy: 8
; WaveLimiterHint : 1
; COMPUTE_PGM_RSRC2:SCRATCH_EN: 0
; COMPUTE_PGM_RSRC2:USER_SGPR: 2
; COMPUTE_PGM_RSRC2:TRAP_HANDLER: 0
; COMPUTE_PGM_RSRC2:TGID_X_EN: 1
; COMPUTE_PGM_RSRC2:TGID_Y_EN: 0
; COMPUTE_PGM_RSRC2:TGID_Z_EN: 0
; COMPUTE_PGM_RSRC2:TIDIG_COMP_CNT: 0
; COMPUTE_PGM_RSRC3_GFX90A:ACCUM_OFFSET: 4
; COMPUTE_PGM_RSRC3_GFX90A:TG_SPLIT: 0
	.text
	.p2alignl 6, 3212836864
	.fill 256, 4, 3212836864
	.section	.AMDGPU.gpr_maximums,"",@progbits
	.set amdgpu.max_num_vgpr, 0
	.set amdgpu.max_num_agpr, 0
	.set amdgpu.max_num_sgpr, 0
	.text
	.type	__hip_cuid_87e791827ccce100,@object ; @__hip_cuid_87e791827ccce100
	.section	.bss,"aw",@nobits
	.globl	__hip_cuid_87e791827ccce100
__hip_cuid_87e791827ccce100:
	.byte	0                               ; 0x0
	.size	__hip_cuid_87e791827ccce100, 1

	.ident	"AMD clang version 20.0.0git (https://github.com/RadeonOpenCompute/llvm-project roc-7.1.0 25425 1b0eada6b0ee93e2e694c8c146d23fca90bc11c5)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym __hip_cuid_87e791827ccce100
	.amdgpu_metadata
---
amdhsa.kernels:
  - .agpr_count:     0
    .args:
      - .address_space:  global
        .offset:         0
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         8
        .size:           8
        .value_kind:     global_buffer
      - .address_space:  global
        .offset:         16
        .size:           8
        .value_kind:     global_buffer
    .group_segment_fixed_size: 0
    .kernarg_segment_align: 8
    .kernarg_segment_size: 24
    .language:       OpenCL C
    .language_version:
      - 2
      - 0
    .max_flat_workgroup_size: 1024
    .name:           _Z22mfma_fp32_32x32x2_fp32PKfS0_Pf
    .private_segment_fixed_size: 0
    .sgpr_count:     14
    .sgpr_spill_count: 0
    .symbol:         _Z22mfma_fp32_32x32x2_fp32PKfS0_Pf.kd
    .uniform_work_group_size: 1
    .uses_dynamic_stack: false
    .vgpr_count:     17
    .vgpr_spill_count: 0
    .wavefront_size: 64
amdhsa.target:   amdgcn-amd-amdhsa--gfx942
amdhsa.version:
  - 1
  - 2
...

	.end_amdgpu_metadata

# __CLANG_OFFLOAD_BUNDLE____END__ hip-amdgcn-amd-amdhsa--gfx942

# __CLANG_OFFLOAD_BUNDLE____START__ host-x86_64-unknown-linux-gnu-
	.file	"mfma.cu"
	.text
	.globl	_Z37__device_stub__mfma_fp32_32x32x2_fp32PKfS0_Pf # -- Begin function _Z37__device_stub__mfma_fp32_32x32x2_fp32PKfS0_Pf
	.p2align	4
	.type	_Z37__device_stub__mfma_fp32_32x32x2_fp32PKfS0_Pf,@function
_Z37__device_stub__mfma_fp32_32x32x2_fp32PKfS0_Pf: # @_Z37__device_stub__mfma_fp32_32x32x2_fp32PKfS0_Pf
	.cfi_startproc
# %bb.0:
	subq	$104, %rsp
	.cfi_def_cfa_offset 112
	movq	%rdi, 72(%rsp)
	movq	%rsi, 64(%rsp)
	movq	%rdx, 56(%rsp)
	leaq	72(%rsp), %rax
	movq	%rax, 80(%rsp)
	leaq	64(%rsp), %rax
	movq	%rax, 88(%rsp)
	leaq	56(%rsp), %rax
	movq	%rax, 96(%rsp)
	leaq	40(%rsp), %rdi
	leaq	24(%rsp), %rsi
	leaq	16(%rsp), %rdx
	leaq	8(%rsp), %rcx
	callq	__hipPopCallConfiguration
	movq	40(%rsp), %rsi
	movl	48(%rsp), %edx
	movq	24(%rsp), %rcx
	movl	32(%rsp), %r8d
	leaq	80(%rsp), %r9
	movl	$_Z22mfma_fp32_32x32x2_fp32PKfS0_Pf, %edi
	pushq	8(%rsp)
	.cfi_adjust_cfa_offset 8
	pushq	24(%rsp)
	.cfi_adjust_cfa_offset 8
	callq	hipLaunchKernel
	addq	$120, %rsp
	.cfi_adjust_cfa_offset -120
	retq
.Lfunc_end0:
	.size	_Z37__device_stub__mfma_fp32_32x32x2_fp32PKfS0_Pf, .Lfunc_end0-_Z37__device_stub__mfma_fp32_32x32x2_fp32PKfS0_Pf
	.cfi_endproc
                                        # -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function main
.LCPI1_0:
	.long	0xbf400000                      # float -0.75
	.long	0xbf000000                      # float -0.5
	.long	0xbe800000                      # float -0.25
	.long	0x00000000                      # float 0
.LCPI1_1:
	.long	0x3e800000                      # float 0.25
	.long	0x3f000000                      # float 0.5
	.long	0x3f400000                      # float 0.75
	.long	0xbf400000                      # float -0.75
.LCPI1_2:
	.long	0xbf000000                      # float -0.5
	.long	0xbe800000                      # float -0.25
	.long	0x00000000                      # float 0
	.long	0x3e800000                      # float 0.25
.LCPI1_3:
	.long	0x3f000000                      # float 0.5
	.long	0x3f400000                      # float 0.75
	.long	0xbf400000                      # float -0.75
	.long	0xbf000000                      # float -0.5
.LCPI1_4:
	.long	0xbe800000                      # float -0.25
	.long	0x00000000                      # float 0
	.long	0x3e800000                      # float 0.25
	.long	0x3f000000                      # float 0.5
.LCPI1_5:
	.long	0x3f400000                      # float 0.75
	.long	0xbf400000                      # float -0.75
	.long	0xbf000000                      # float -0.5
	.long	0xbe800000                      # float -0.25
.LCPI1_6:
	.long	0x00000000                      # float 0
	.long	0x3e800000                      # float 0.25
	.long	0x3f000000                      # float 0.5
	.long	0x3f400000                      # float 0.75
.LCPI1_7:
	.long	0xbf800000                      # float -1
	.long	0xbf000000                      # float -0.5
	.long	0x00000000                      # float 0
	.long	0x3f000000                      # float 0.5
.LCPI1_8:
	.long	0x3f800000                      # float 1
	.long	0xbf800000                      # float -1
	.long	0xbf000000                      # float -0.5
	.long	0x00000000                      # float 0
.LCPI1_9:
	.long	0x3f000000                      # float 0.5
	.long	0x3f800000                      # float 1
	.long	0xbf800000                      # float -1
	.long	0xbf000000                      # float -0.5
.LCPI1_10:
	.long	0x00000000                      # float 0
	.long	0x3f000000                      # float 0.5
	.long	0x3f800000                      # float 1
	.long	0xbf800000                      # float -1
.LCPI1_11:
	.long	0xbf000000                      # float -0.5
	.long	0x00000000                      # float 0
	.long	0x3f000000                      # float 0.5
	.long	0x3f800000                      # float 1
.LCPI1_12:
	.long	0xbf800000                      # float -1
	.long	0xbf800000                      # float -1
	.long	0xbf800000                      # float -1
	.long	0xbf800000                      # float -1
.LCPI1_13:
	.long	0x3f800000                      # float 1
	.long	0x3f800000                      # float 1
	.long	0x3f800000                      # float 1
	.long	0x3f800000                      # float 1
.LCPI1_14:
	.long	0xbf000000                      # float -0.5
	.long	0xbf000000                      # float -0.5
	.long	0xbf000000                      # float -0.5
	.long	0xbf000000                      # float -0.5
.LCPI1_15:
	.long	0x3f000000                      # float 0.5
	.long	0x3f000000                      # float 0.5
	.long	0x3f000000                      # float 0.5
	.long	0x3f000000                      # float 0.5
.LCPI1_16:
	.quad	0x7fffffffffffffff              # double NaN
	.quad	0x7fffffffffffffff              # double NaN
.LCPI1_18:
	.long	0x7fffffff                      # float NaN
	.long	0x7fffffff                      # float NaN
	.long	0x7fffffff                      # float NaN
	.long	0x7fffffff                      # float NaN
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI1_17:
	.quad	0x3f50624dd2f1a9fc              # double 0.001
	.text
	.globl	main
	.p2align	4
	.type	main,@function
main:                                   # @main
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 3, __gxx_personality_v0
	.cfi_lsda 3, .Lexception0
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$888, %rsp                      # imm = 0x378
	.cfi_def_cfa_offset 944
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	.cfi_escape 0x2e, 0x00
	movl	$256, %edi                      # imm = 0x100
	callq	_Znwm
	movq	%rax, %rbx
	xorps	%xmm0, %xmm0
	movups	%xmm0, (%rax)
	movups	%xmm0, 16(%rax)
	movups	%xmm0, 32(%rax)
	movups	%xmm0, 48(%rax)
	movups	%xmm0, 64(%rax)
	movups	%xmm0, 80(%rax)
	movups	%xmm0, 96(%rax)
	movups	%xmm0, 112(%rax)
	movups	%xmm0, 128(%rax)
	movups	%xmm0, 144(%rax)
	movups	%xmm0, 160(%rax)
	movups	%xmm0, 176(%rax)
	movups	%xmm0, 192(%rax)
	movups	%xmm0, 208(%rax)
	movups	%xmm0, 224(%rax)
	movups	%xmm0, 240(%rax)
.Ltmp0:
	.cfi_escape 0x2e, 0x00
	movl	$256, %edi                      # imm = 0x100
	callq	_Znwm
.Ltmp1:
# %bb.1:
	movq	%rax, %r14
	xorps	%xmm0, %xmm0
	movups	%xmm0, 240(%rax)
	movups	%xmm0, 224(%rax)
	movups	%xmm0, 208(%rax)
	movups	%xmm0, 192(%rax)
	movups	%xmm0, 176(%rax)
	movups	%xmm0, 160(%rax)
	movups	%xmm0, 144(%rax)
	movups	%xmm0, 128(%rax)
	movups	%xmm0, 112(%rax)
	movups	%xmm0, 96(%rax)
	movups	%xmm0, 80(%rax)
	movups	%xmm0, 64(%rax)
	movups	%xmm0, 48(%rax)
	movups	%xmm0, 32(%rax)
	movups	%xmm0, 16(%rax)
	movups	%xmm0, (%rax)
.Ltmp3:
	.cfi_escape 0x2e, 0x00
	movl	$4096, %edi                     # imm = 0x1000
	callq	_Znwm
.Ltmp4:
# %bb.2:
	movq	%rax, %r15
	.cfi_escape 0x2e, 0x00
	movl	$4096, %edx                     # imm = 0x1000
	movq	%rax, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.Ltmp6:
	.cfi_escape 0x2e, 0x00
	movl	$4096, %edi                     # imm = 0x1000
	callq	_Znwm
.Ltmp7:
# %bb.3:
	.cfi_escape 0x2e, 0x00
	xorl	%r13d, %r13d
	movl	$4096, %edx                     # imm = 0x1000
	movq	%rax, %r12
	movq	%rax, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movaps	.LCPI1_0(%rip), %xmm0           # xmm0 = [-7.5E-1,-5.0E-1,-2.5E-1,0.0E+0]
	movups	%xmm0, (%rbx)
	movaps	.LCPI1_1(%rip), %xmm1           # xmm1 = [2.5E-1,5.0E-1,7.5E-1,-7.5E-1]
	movups	%xmm1, 16(%rbx)
	movaps	.LCPI1_2(%rip), %xmm2           # xmm2 = [-5.0E-1,-2.5E-1,0.0E+0,2.5E-1]
	movups	%xmm2, 32(%rbx)
	movaps	.LCPI1_3(%rip), %xmm3           # xmm3 = [5.0E-1,7.5E-1,-7.5E-1,-5.0E-1]
	movups	%xmm3, 48(%rbx)
	movaps	.LCPI1_4(%rip), %xmm4           # xmm4 = [-2.5E-1,0.0E+0,2.5E-1,5.0E-1]
	movups	%xmm4, 64(%rbx)
	movaps	.LCPI1_5(%rip), %xmm5           # xmm5 = [7.5E-1,-7.5E-1,-5.0E-1,-2.5E-1]
	movups	%xmm5, 80(%rbx)
	movaps	.LCPI1_6(%rip), %xmm6           # xmm6 = [0.0E+0,2.5E-1,5.0E-1,7.5E-1]
	movups	%xmm6, 96(%rbx)
	movups	%xmm0, 112(%rbx)
	movups	%xmm1, 128(%rbx)
	movups	%xmm2, 144(%rbx)
	movups	%xmm3, 160(%rbx)
	movups	%xmm4, 176(%rbx)
	movups	%xmm5, 192(%rbx)
	movups	%xmm6, 208(%rbx)
	movups	%xmm0, 224(%rbx)
	movups	%xmm1, 240(%rbx)
	movaps	.LCPI1_7(%rip), %xmm0           # xmm0 = [-1.0E+0,-5.0E-1,0.0E+0,5.0E-1]
	movups	%xmm0, (%r14)
	movaps	.LCPI1_8(%rip), %xmm1           # xmm1 = [1.0E+0,-1.0E+0,-5.0E-1,0.0E+0]
	movups	%xmm1, 16(%r14)
	movaps	.LCPI1_9(%rip), %xmm2           # xmm2 = [5.0E-1,1.0E+0,-1.0E+0,-5.0E-1]
	movups	%xmm2, 32(%r14)
	movaps	.LCPI1_10(%rip), %xmm3          # xmm3 = [0.0E+0,5.0E-1,1.0E+0,-1.0E+0]
	movups	%xmm3, 48(%r14)
	movaps	.LCPI1_11(%rip), %xmm4          # xmm4 = [-5.0E-1,0.0E+0,5.0E-1,1.0E+0]
	movups	%xmm4, 64(%r14)
	movups	%xmm0, 80(%r14)
	movups	%xmm1, 96(%r14)
	movups	%xmm2, 112(%r14)
	movups	%xmm3, 128(%r14)
	movups	%xmm4, 144(%r14)
	movups	%xmm0, 160(%r14)
	movups	%xmm1, 176(%r14)
	movups	%xmm2, 192(%r14)
	movups	%xmm3, 208(%r14)
	movups	%xmm4, 224(%r14)
	movups	%xmm0, 240(%r14)
	movups	164(%r14), %xmm0
	movups	168(%r14), %xmm1
	movups	36(%r14), %xmm2
	movups	40(%r14), %xmm3
	movups	148(%r14), %xmm4
	movups	152(%r14), %xmm5
	movups	156(%r14), %xmm6
	movups	20(%r14), %xmm7
	movups	24(%r14), %xmm8
	movups	28(%r14), %xmm9
	movups	132(%r14), %xmm10
	movups	136(%r14), %xmm11
	movups	140(%r14), %xmm12
	movups	4(%r14), %xmm13
	movups	8(%r14), %xmm14
	movups	12(%r14), %xmm15
	shufps	$0, %xmm13, %xmm13              # xmm13 = xmm13[0,0,0,0]
	movaps	%xmm13, 656(%rsp)               # 16-byte Spill
	shufps	$0, %xmm10, %xmm10              # xmm10 = xmm10[0,0,0,0]
	movaps	%xmm10, 704(%rsp)               # 16-byte Spill
	shufps	$0, %xmm14, %xmm14              # xmm14 = xmm14[0,0,0,0]
	movaps	%xmm14, 640(%rsp)               # 16-byte Spill
	shufps	$0, %xmm11, %xmm11              # xmm11 = xmm11[0,0,0,0]
	movaps	%xmm11, 688(%rsp)               # 16-byte Spill
	shufps	$0, %xmm15, %xmm15              # xmm15 = xmm15[0,0,0,0]
	movaps	%xmm15, 624(%rsp)               # 16-byte Spill
	shufps	$0, %xmm12, %xmm12              # xmm12 = xmm12[0,0,0,0]
	movaps	%xmm12, 672(%rsp)               # 16-byte Spill
	shufps	$0, %xmm7, %xmm7                # xmm7 = xmm7[0,0,0,0]
	movaps	%xmm7, 752(%rsp)                # 16-byte Spill
	shufps	$0, %xmm4, %xmm4                # xmm4 = xmm4[0,0,0,0]
	movaps	%xmm4, 800(%rsp)                # 16-byte Spill
	shufps	$0, %xmm8, %xmm8                # xmm8 = xmm8[0,0,0,0]
	movaps	%xmm8, 736(%rsp)                # 16-byte Spill
	shufps	$0, %xmm5, %xmm5                # xmm5 = xmm5[0,0,0,0]
	movaps	%xmm5, 784(%rsp)                # 16-byte Spill
	shufps	$0, %xmm9, %xmm9                # xmm9 = xmm9[0,0,0,0]
	movaps	%xmm9, 720(%rsp)                # 16-byte Spill
	shufps	$0, %xmm6, %xmm6                # xmm6 = xmm6[0,0,0,0]
	movaps	%xmm6, 768(%rsp)                # 16-byte Spill
	shufps	$0, %xmm2, %xmm2                # xmm2 = xmm2[0,0,0,0]
	movaps	%xmm2, 832(%rsp)                # 16-byte Spill
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 864(%rsp)                # 16-byte Spill
	shufps	$0, %xmm3, %xmm3                # xmm3 = xmm3[0,0,0,0]
	movaps	%xmm3, 816(%rsp)                # 16-byte Spill
	shufps	$0, %xmm1, %xmm1                # xmm1 = xmm1[0,0,0,0]
	movaps	%xmm1, 848(%rsp)                # 16-byte Spill
	movups	44(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 608(%rsp)                # 16-byte Spill
	movups	172(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 592(%rsp)                # 16-byte Spill
	movups	52(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 576(%rsp)                # 16-byte Spill
	movups	180(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 560(%rsp)                # 16-byte Spill
	movups	56(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 544(%rsp)                # 16-byte Spill
	movups	184(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 528(%rsp)                # 16-byte Spill
	movups	60(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 512(%rsp)                # 16-byte Spill
	movups	188(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 496(%rsp)                # 16-byte Spill
	movups	68(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 480(%rsp)                # 16-byte Spill
	movups	196(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 464(%rsp)                # 16-byte Spill
	movups	72(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 448(%rsp)                # 16-byte Spill
	movups	200(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 432(%rsp)                # 16-byte Spill
	movups	76(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 416(%rsp)                # 16-byte Spill
	movups	204(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 400(%rsp)                # 16-byte Spill
	movups	84(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 384(%rsp)                # 16-byte Spill
	movups	212(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 368(%rsp)                # 16-byte Spill
	movups	88(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 352(%rsp)                # 16-byte Spill
	movups	216(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 336(%rsp)                # 16-byte Spill
	movups	92(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 320(%rsp)                # 16-byte Spill
	movups	220(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 304(%rsp)                # 16-byte Spill
	movups	100(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 288(%rsp)                # 16-byte Spill
	movups	228(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 272(%rsp)                # 16-byte Spill
	movups	104(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 256(%rsp)                # 16-byte Spill
	movups	232(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 240(%rsp)                # 16-byte Spill
	movups	108(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 224(%rsp)                # 16-byte Spill
	movups	236(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 208(%rsp)                # 16-byte Spill
	movups	116(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 192(%rsp)                # 16-byte Spill
	movss	244(%r14), %xmm0                # xmm0 = mem[0],zero,zero,zero
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 176(%rsp)                # 16-byte Spill
	movups	120(%r14), %xmm0
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 160(%rsp)                # 16-byte Spill
	movss	248(%r14), %xmm0                # xmm0 = mem[0],zero,zero,zero
	shufps	$0, %xmm0, %xmm0                # xmm0 = xmm0[0,0,0,0]
	movaps	%xmm0, 144(%rsp)                # 16-byte Spill
	movups	124(%r14), %xmm14
	shufps	$0, %xmm14, %xmm14              # xmm14 = xmm14[0,0,0,0]
	movss	252(%r14), %xmm15               # xmm15 = mem[0],zero,zero,zero
	shufps	$0, %xmm15, %xmm15              # xmm15 = xmm15[0,0,0,0]
	movq	%r12, 16(%rsp)                  # 8-byte Spill
	xorps	%xmm1, %xmm1
	movaps	.LCPI1_14(%rip), %xmm12         # xmm12 = [-5.0E-1,-5.0E-1,-5.0E-1,-5.0E-1]
	movaps	.LCPI1_15(%rip), %xmm13         # xmm13 = [5.0E-1,5.0E-1,5.0E-1,5.0E-1]
	.p2align	4
.LBB1_4:                                # =>This Inner Loop Header: Depth=1
	movups	(%rbx,%r13,8), %xmm10
	movups	16(%rbx,%r13,8), %xmm0
	movaps	%xmm10, %xmm2
	shufps	$136, %xmm0, %xmm2              # xmm2 = xmm2[0,2],xmm0[0,2]
	shufps	$221, %xmm0, %xmm10             # xmm10 = xmm10[1,3],xmm0[1,3]
	movaps	%xmm2, %xmm0
	movaps	.LCPI1_12(%rip), %xmm8          # xmm8 = [-1.0E+0,-1.0E+0,-1.0E+0,-1.0E+0]
	mulps	%xmm8, %xmm0
	addps	%xmm1, %xmm0
	movaps	%xmm10, %xmm11
	mulps	%xmm1, %xmm11
	addps	%xmm0, %xmm11
	movaps	%xmm2, %xmm3
	mulps	640(%rsp), %xmm3                # 16-byte Folded Reload
	addps	%xmm1, %xmm3
	movaps	%xmm10, %xmm0
	mulps	688(%rsp), %xmm0                # 16-byte Folded Reload
	addps	%xmm3, %xmm0
	movaps	%xmm2, %xmm4
	mulps	624(%rsp), %xmm4                # 16-byte Folded Reload
	addps	%xmm1, %xmm4
	movaps	%xmm10, %xmm3
	mulps	672(%rsp), %xmm3                # 16-byte Folded Reload
	addps	%xmm4, %xmm3
	movaps	%xmm3, %xmm4
	movlhps	%xmm0, %xmm4                    # xmm4 = xmm4[0],xmm0[0]
	movaps	%xmm2, %xmm5
	mulps	656(%rsp), %xmm5                # 16-byte Folded Reload
	addps	%xmm1, %xmm5
	movaps	%xmm10, %xmm6
	mulps	704(%rsp), %xmm6                # 16-byte Folded Reload
	addps	%xmm5, %xmm6
	movaps	%xmm11, %xmm5
	unpcklps	%xmm6, %xmm5                    # xmm5 = xmm5[0],xmm6[0],xmm5[1],xmm6[1]
	shufps	$36, %xmm4, %xmm5               # xmm5 = xmm5[0,1],xmm4[2,0]
	movups	%xmm5, (%r12)
	movaps	%xmm6, %xmm4
	shufps	$17, %xmm11, %xmm4              # xmm4 = xmm4[1,0],xmm11[1,0]
	movaps	%xmm3, %xmm5
	shufps	$17, %xmm0, %xmm5               # xmm5 = xmm5[1,0],xmm0[1,0]
	shufps	$34, %xmm5, %xmm4               # xmm4 = xmm4[2,0],xmm5[2,0]
	movups	%xmm4, 128(%r12)
	movaps	%xmm11, %xmm4
	unpckhps	%xmm6, %xmm4                    # xmm4 = xmm4[2],xmm6[2],xmm4[3],xmm6[3]
	movaps	%xmm0, %xmm5
	unpckhps	%xmm3, %xmm5                    # xmm5 = xmm5[2],xmm3[2],xmm5[3],xmm3[3]
	movlhps	%xmm5, %xmm4                    # xmm4 = xmm4[0],xmm5[0]
	movups	%xmm4, 256(%r12)
	shufps	$255, %xmm11, %xmm6             # xmm6 = xmm6[3,3],xmm11[3,3]
	shufps	$255, %xmm0, %xmm3              # xmm3 = xmm3[3,3],xmm0[3,3]
	shufps	$34, %xmm3, %xmm6               # xmm6 = xmm6[2,0],xmm3[2,0]
	movups	%xmm6, 384(%r12)
	movaps	%xmm2, %xmm0
	movaps	.LCPI1_13(%rip), %xmm9          # xmm9 = [1.0E+0,1.0E+0,1.0E+0,1.0E+0]
	mulps	%xmm9, %xmm0
	addps	%xmm1, %xmm0
	movaps	%xmm10, %xmm3
	mulps	%xmm12, %xmm3
	addps	%xmm0, %xmm3
	movaps	%xmm2, %xmm4
	mulps	736(%rsp), %xmm4                # 16-byte Folded Reload
	addps	%xmm1, %xmm4
	movaps	%xmm10, %xmm0
	mulps	784(%rsp), %xmm0                # 16-byte Folded Reload
	addps	%xmm4, %xmm0
	movaps	%xmm2, %xmm5
	mulps	720(%rsp), %xmm5                # 16-byte Folded Reload
	addps	%xmm1, %xmm5
	movaps	%xmm10, %xmm4
	mulps	768(%rsp), %xmm4                # 16-byte Folded Reload
	addps	%xmm5, %xmm4
	movaps	%xmm4, %xmm5
	movlhps	%xmm0, %xmm5                    # xmm5 = xmm5[0],xmm0[0]
	movaps	%xmm2, %xmm6
	mulps	752(%rsp), %xmm6                # 16-byte Folded Reload
	addps	%xmm1, %xmm6
	movaps	%xmm10, %xmm7
	mulps	800(%rsp), %xmm7                # 16-byte Folded Reload
	addps	%xmm6, %xmm7
	movaps	%xmm3, %xmm6
	unpcklps	%xmm7, %xmm6                    # xmm6 = xmm6[0],xmm7[0],xmm6[1],xmm7[1]
	shufps	$36, %xmm5, %xmm6               # xmm6 = xmm6[0,1],xmm5[2,0]
	movups	%xmm6, 16(%r12)
	movaps	%xmm7, %xmm5
	shufps	$17, %xmm3, %xmm5               # xmm5 = xmm5[1,0],xmm3[1,0]
	movaps	%xmm4, %xmm6
	shufps	$17, %xmm0, %xmm6               # xmm6 = xmm6[1,0],xmm0[1,0]
	shufps	$34, %xmm6, %xmm5               # xmm5 = xmm5[2,0],xmm6[2,0]
	movups	%xmm5, 144(%r12)
	movaps	%xmm3, %xmm5
	unpckhps	%xmm7, %xmm5                    # xmm5 = xmm5[2],xmm7[2],xmm5[3],xmm7[3]
	movaps	%xmm0, %xmm6
	unpckhps	%xmm4, %xmm6                    # xmm6 = xmm6[2],xmm4[2],xmm6[3],xmm4[3]
	movlhps	%xmm6, %xmm5                    # xmm5 = xmm5[0],xmm6[0]
	movups	%xmm5, 272(%r12)
	shufps	$255, %xmm3, %xmm7              # xmm7 = xmm7[3,3],xmm3[3,3]
	shufps	$255, %xmm0, %xmm4              # xmm4 = xmm4[3,3],xmm0[3,3]
	shufps	$34, %xmm4, %xmm7               # xmm7 = xmm7[2,0],xmm4[2,0]
	movups	%xmm7, 400(%r12)
	movaps	%xmm2, %xmm0
	mulps	%xmm13, %xmm0
	addps	%xmm1, %xmm0
	movaps	%xmm10, %xmm4
	mulps	%xmm8, %xmm4
	addps	%xmm0, %xmm4
	movaps	%xmm2, %xmm5
	mulps	816(%rsp), %xmm5                # 16-byte Folded Reload
	addps	%xmm1, %xmm5
	movaps	%xmm10, %xmm0
	mulps	848(%rsp), %xmm0                # 16-byte Folded Reload
	addps	%xmm5, %xmm0
	movaps	%xmm2, %xmm6
	mulps	608(%rsp), %xmm6                # 16-byte Folded Reload
	addps	%xmm1, %xmm6
	movaps	%xmm10, %xmm5
	mulps	592(%rsp), %xmm5                # 16-byte Folded Reload
	addps	%xmm6, %xmm5
	movaps	%xmm5, %xmm6
	movlhps	%xmm0, %xmm6                    # xmm6 = xmm6[0],xmm0[0]
	movaps	%xmm2, %xmm7
	mulps	832(%rsp), %xmm7                # 16-byte Folded Reload
	addps	%xmm1, %xmm7
	movaps	%xmm10, %xmm8
	mulps	864(%rsp), %xmm8                # 16-byte Folded Reload
	addps	%xmm7, %xmm8
	movaps	%xmm4, %xmm7
	unpcklps	%xmm8, %xmm7                    # xmm7 = xmm7[0],xmm8[0],xmm7[1],xmm8[1]
	shufps	$36, %xmm6, %xmm7               # xmm7 = xmm7[0,1],xmm6[2,0]
	movups	%xmm7, 32(%r12)
	movaps	%xmm8, %xmm6
	shufps	$17, %xmm4, %xmm6               # xmm6 = xmm6[1,0],xmm4[1,0]
	shufps	$226, %xmm4, %xmm6              # xmm6 = xmm6[2,0],xmm4[2,3]
	movlps	%xmm6, 160(%r12)
	movaps	%xmm4, %xmm6
	unpckhps	%xmm8, %xmm6                    # xmm6 = xmm6[2],xmm8[2],xmm6[3],xmm8[3]
	movlps	%xmm6, 288(%r12)
	shufps	$255, %xmm4, %xmm8              # xmm8 = xmm8[3,3],xmm4[3,3]
	shufps	$226, %xmm4, %xmm8              # xmm8 = xmm8[2,0],xmm4[2,3]
	movlps	%xmm8, 416(%r12)
	movaps	%xmm5, %xmm6
	shufps	$17, %xmm0, %xmm6               # xmm6 = xmm6[1,0],xmm0[1,0]
	movaps	%xmm2, %xmm7
	mulps	%xmm1, %xmm7
	addps	%xmm1, %xmm7
	movaps	%xmm10, %xmm8
	mulps	%xmm9, %xmm8
	addps	%xmm7, %xmm8
	movaps	%xmm2, %xmm7
	mulps	576(%rsp), %xmm7                # 16-byte Folded Reload
	addps	%xmm1, %xmm7
	movaps	%xmm10, %xmm9
	mulps	560(%rsp), %xmm9                # 16-byte Folded Reload
	addps	%xmm7, %xmm9
	movaps	%xmm9, %xmm7
	shufps	$17, %xmm8, %xmm7               # xmm7 = xmm7[1,0],xmm8[1,0]
	shufps	$34, %xmm7, %xmm6               # xmm6 = xmm6[2,0],xmm7[2,0]
	movups	%xmm6, 168(%r12)
	movaps	%xmm0, %xmm6
	unpckhps	%xmm5, %xmm6                    # xmm6 = xmm6[2],xmm5[2],xmm6[3],xmm5[3]
	movaps	%xmm8, %xmm7
	unpckhps	%xmm9, %xmm7                    # xmm7 = xmm7[2],xmm9[2],xmm7[3],xmm9[3]
	movlhps	%xmm7, %xmm6                    # xmm6 = xmm6[0],xmm7[0]
	movups	%xmm6, 296(%r12)
	shufps	$255, %xmm0, %xmm5              # xmm5 = xmm5[3,3],xmm0[3,3]
	movaps	%xmm9, %xmm0
	shufps	$255, %xmm8, %xmm0              # xmm0 = xmm0[3,3],xmm8[3,3]
	shufps	$34, %xmm0, %xmm5               # xmm5 = xmm5[2,0],xmm0[2,0]
	movups	%xmm5, 424(%r12)
	movss	%xmm8, 48(%r12)
	movss	%xmm9, 52(%r12)
	movaps	%xmm2, %xmm5
	mulps	544(%rsp), %xmm5                # 16-byte Folded Reload
	addps	%xmm1, %xmm5
	movaps	%xmm10, %xmm0
	mulps	528(%rsp), %xmm0                # 16-byte Folded Reload
	addps	%xmm5, %xmm0
	movaps	%xmm2, %xmm6
	mulps	%xmm12, %xmm6
	addps	%xmm1, %xmm6
	movaps	%xmm10, %xmm5
	mulps	%xmm13, %xmm5
	addps	%xmm6, %xmm5
	movaps	%xmm2, %xmm7
	mulps	480(%rsp), %xmm7                # 16-byte Folded Reload
	addps	%xmm1, %xmm7
	movaps	%xmm10, %xmm6
	mulps	464(%rsp), %xmm6                # 16-byte Folded Reload
	addps	%xmm7, %xmm6
	movaps	%xmm5, %xmm7
	unpcklps	%xmm6, %xmm7                    # xmm7 = xmm7[0],xmm6[0],xmm7[1],xmm6[1]
	movaps	%xmm2, %xmm8
	mulps	512(%rsp), %xmm8                # 16-byte Folded Reload
	addps	%xmm1, %xmm8
	movaps	%xmm10, %xmm9
	mulps	496(%rsp), %xmm9                # 16-byte Folded Reload
	addps	%xmm8, %xmm9
	movaps	%xmm0, %xmm8
	unpcklps	%xmm9, %xmm8                    # xmm8 = xmm8[0],xmm9[0],xmm8[1],xmm9[1]
	movlhps	%xmm7, %xmm8                    # xmm8 = xmm8[0],xmm7[0]
	movups	%xmm8, 56(%r12)
	movaps	%xmm9, %xmm7
	shufps	$17, %xmm0, %xmm7               # xmm7 = xmm7[1,0],xmm0[1,0]
	movaps	%xmm6, %xmm8
	shufps	$17, %xmm5, %xmm8               # xmm8 = xmm8[1,0],xmm5[1,0]
	shufps	$34, %xmm8, %xmm7               # xmm7 = xmm7[2,0],xmm8[2,0]
	movups	%xmm7, 184(%r12)
	movaps	%xmm0, %xmm7
	unpckhps	%xmm9, %xmm7                    # xmm7 = xmm7[2],xmm9[2],xmm7[3],xmm9[3]
	movaps	%xmm5, %xmm8
	unpckhps	%xmm6, %xmm8                    # xmm8 = xmm8[2],xmm6[2],xmm8[3],xmm6[3]
	movlhps	%xmm8, %xmm7                    # xmm7 = xmm7[0],xmm8[0]
	movups	%xmm7, 312(%r12)
	shufps	$255, %xmm0, %xmm9              # xmm9 = xmm9[3,3],xmm0[3,3]
	shufps	$255, %xmm5, %xmm6              # xmm6 = xmm6[3,3],xmm5[3,3]
	shufps	$34, %xmm6, %xmm9               # xmm9 = xmm9[2,0],xmm6[2,0]
	movups	%xmm9, 440(%r12)
	movaps	%xmm2, %xmm5
	mulps	448(%rsp), %xmm5                # 16-byte Folded Reload
	addps	%xmm1, %xmm5
	movaps	%xmm10, %xmm0
	mulps	432(%rsp), %xmm0                # 16-byte Folded Reload
	addps	%xmm5, %xmm0
	movaps	%xmm2, %xmm6
	mulps	384(%rsp), %xmm6                # 16-byte Folded Reload
	addps	%xmm1, %xmm6
	movaps	%xmm10, %xmm5
	mulps	368(%rsp), %xmm5                # 16-byte Folded Reload
	addps	%xmm6, %xmm5
	movaps	%xmm11, %xmm6
	unpcklps	%xmm5, %xmm6                    # xmm6 = xmm6[0],xmm5[0],xmm6[1],xmm5[1]
	movaps	%xmm2, %xmm7
	mulps	416(%rsp), %xmm7                # 16-byte Folded Reload
	addps	%xmm1, %xmm7
	movaps	%xmm10, %xmm8
	mulps	400(%rsp), %xmm8                # 16-byte Folded Reload
	addps	%xmm7, %xmm8
	movaps	%xmm0, %xmm7
	unpcklps	%xmm8, %xmm7                    # xmm7 = xmm7[0],xmm8[0],xmm7[1],xmm8[1]
	movlhps	%xmm6, %xmm7                    # xmm7 = xmm7[0],xmm6[0]
	movups	%xmm7, 72(%r12)
	movaps	%xmm8, %xmm6
	shufps	$17, %xmm0, %xmm6               # xmm6 = xmm6[1,0],xmm0[1,0]
	movaps	%xmm5, %xmm7
	shufps	$17, %xmm11, %xmm7              # xmm7 = xmm7[1,0],xmm11[1,0]
	shufps	$34, %xmm7, %xmm6               # xmm6 = xmm6[2,0],xmm7[2,0]
	movups	%xmm6, 200(%r12)
	movaps	%xmm0, %xmm6
	unpckhps	%xmm8, %xmm6                    # xmm6 = xmm6[2],xmm8[2],xmm6[3],xmm8[3]
	movaps	%xmm11, %xmm7
	unpckhps	%xmm5, %xmm7                    # xmm7 = xmm7[2],xmm5[2],xmm7[3],xmm5[3]
	movlhps	%xmm7, %xmm6                    # xmm6 = xmm6[0],xmm7[0]
	movups	%xmm6, 328(%r12)
	shufps	$255, %xmm0, %xmm8              # xmm8 = xmm8[3,3],xmm0[3,3]
	shufps	$255, %xmm11, %xmm5             # xmm5 = xmm5[3,3],xmm11[3,3]
	shufps	$34, %xmm5, %xmm8               # xmm8 = xmm8[2,0],xmm5[2,0]
	movups	%xmm8, 456(%r12)
	movaps	%xmm2, %xmm5
	mulps	352(%rsp), %xmm5                # 16-byte Folded Reload
	addps	%xmm1, %xmm5
	movaps	%xmm10, %xmm0
	mulps	336(%rsp), %xmm0                # 16-byte Folded Reload
	addps	%xmm5, %xmm0
	movaps	%xmm2, %xmm6
	mulps	288(%rsp), %xmm6                # 16-byte Folded Reload
	addps	%xmm1, %xmm6
	movaps	%xmm10, %xmm5
	mulps	272(%rsp), %xmm5                # 16-byte Folded Reload
	addps	%xmm6, %xmm5
	movaps	%xmm3, %xmm6
	unpcklps	%xmm5, %xmm6                    # xmm6 = xmm6[0],xmm5[0],xmm6[1],xmm5[1]
	movaps	%xmm2, %xmm7
	mulps	320(%rsp), %xmm7                # 16-byte Folded Reload
	addps	%xmm1, %xmm7
	movaps	%xmm10, %xmm8
	mulps	304(%rsp), %xmm8                # 16-byte Folded Reload
	addps	%xmm7, %xmm8
	movaps	%xmm0, %xmm7
	unpcklps	%xmm8, %xmm7                    # xmm7 = xmm7[0],xmm8[0],xmm7[1],xmm8[1]
	movlhps	%xmm6, %xmm7                    # xmm7 = xmm7[0],xmm6[0]
	movups	%xmm7, 88(%r12)
	movaps	%xmm8, %xmm6
	shufps	$17, %xmm0, %xmm6               # xmm6 = xmm6[1,0],xmm0[1,0]
	movaps	%xmm5, %xmm7
	shufps	$17, %xmm3, %xmm7               # xmm7 = xmm7[1,0],xmm3[1,0]
	shufps	$34, %xmm7, %xmm6               # xmm6 = xmm6[2,0],xmm7[2,0]
	movups	%xmm6, 216(%r12)
	movaps	%xmm0, %xmm6
	unpckhps	%xmm8, %xmm6                    # xmm6 = xmm6[2],xmm8[2],xmm6[3],xmm8[3]
	movaps	%xmm3, %xmm7
	unpckhps	%xmm5, %xmm7                    # xmm7 = xmm7[2],xmm5[2],xmm7[3],xmm5[3]
	movlhps	%xmm7, %xmm6                    # xmm6 = xmm6[0],xmm7[0]
	movups	%xmm6, 344(%r12)
	shufps	$255, %xmm0, %xmm8              # xmm8 = xmm8[3,3],xmm0[3,3]
	shufps	$255, %xmm3, %xmm5              # xmm5 = xmm5[3,3],xmm3[3,3]
	shufps	$34, %xmm5, %xmm8               # xmm8 = xmm8[2,0],xmm5[2,0]
	movups	%xmm8, 472(%r12)
	movaps	%xmm2, %xmm0
	mulps	256(%rsp), %xmm0                # 16-byte Folded Reload
	addps	%xmm1, %xmm0
	movaps	%xmm10, %xmm3
	mulps	240(%rsp), %xmm3                # 16-byte Folded Reload
	addps	%xmm0, %xmm3
	movss	%xmm3, 104(%r12)
	movaps	%xmm2, %xmm0
	mulps	224(%rsp), %xmm0                # 16-byte Folded Reload
	addps	%xmm1, %xmm0
	movaps	%xmm10, %xmm5
	mulps	208(%rsp), %xmm5                # 16-byte Folded Reload
	addps	%xmm0, %xmm5
	movss	%xmm5, 108(%r12)
	movaps	%xmm5, %xmm0
	shufps	$17, %xmm3, %xmm0               # xmm0 = xmm0[1,0],xmm3[1,0]
	shufps	$226, %xmm3, %xmm0              # xmm0 = xmm0[2,0],xmm3[2,3]
	movlps	%xmm0, 232(%r12)
	movaps	%xmm3, %xmm0
	unpckhps	%xmm5, %xmm0                    # xmm0 = xmm0[2],xmm5[2],xmm0[3],xmm5[3]
	movlps	%xmm0, 360(%r12)
	shufps	$255, %xmm3, %xmm5              # xmm5 = xmm5[3,3],xmm3[3,3]
	shufps	$226, %xmm3, %xmm5              # xmm5 = xmm5[2,0],xmm3[2,3]
	movlps	%xmm5, 488(%r12)
	movss	%xmm4, 112(%r12)
	movaps	%xmm2, %xmm0
	mulps	192(%rsp), %xmm0                # 16-byte Folded Reload
	addps	%xmm1, %xmm0
	movaps	%xmm10, %xmm3
	mulps	176(%rsp), %xmm3                # 16-byte Folded Reload
	addps	%xmm0, %xmm3
	movss	%xmm3, 116(%r12)
	movaps	%xmm3, %xmm0
	shufps	$17, %xmm4, %xmm0               # xmm0 = xmm0[1,0],xmm4[1,0]
	shufps	$226, %xmm4, %xmm0              # xmm0 = xmm0[2,0],xmm4[2,3]
	movlps	%xmm0, 240(%r12)
	movaps	%xmm4, %xmm0
	unpckhps	%xmm3, %xmm0                    # xmm0 = xmm0[2],xmm3[2],xmm0[3],xmm3[3]
	movlps	%xmm0, 368(%r12)
	shufps	$255, %xmm4, %xmm3              # xmm3 = xmm3[3,3],xmm4[3,3]
	shufps	$226, %xmm4, %xmm3              # xmm3 = xmm3[2,0],xmm4[2,3]
	movlps	%xmm3, 496(%r12)
	movaps	%xmm2, %xmm0
	mulps	160(%rsp), %xmm0                # 16-byte Folded Reload
	addps	%xmm1, %xmm0
	movaps	%xmm10, %xmm3
	mulps	144(%rsp), %xmm3                # 16-byte Folded Reload
	addps	%xmm0, %xmm3
	movss	%xmm3, 120(%r12)
	mulps	%xmm14, %xmm2
	addps	%xmm1, %xmm2
	mulps	%xmm15, %xmm10
	addps	%xmm2, %xmm10
	movss	%xmm10, 124(%r12)
	movaps	%xmm10, %xmm0
	shufps	$17, %xmm3, %xmm0               # xmm0 = xmm0[1,0],xmm3[1,0]
	shufps	$226, %xmm3, %xmm0              # xmm0 = xmm0[2,0],xmm3[2,3]
	movlps	%xmm0, 248(%r12)
	movaps	%xmm3, %xmm0
	unpckhps	%xmm10, %xmm0                   # xmm0 = xmm0[2],xmm10[2],xmm0[3],xmm10[3]
	movlps	%xmm0, 376(%r12)
	shufps	$255, %xmm3, %xmm10             # xmm10 = xmm10[3,3],xmm3[3,3]
	shufps	$226, %xmm3, %xmm10             # xmm10 = xmm10[2,0],xmm3[2,3]
	movlps	%xmm10, 504(%r12)
	addq	$4, %r13
	addq	$512, %r12                      # imm = 0x200
	cmpq	$32, %r13
	jne	.LBB1_4
# %bb.5:
	movq	$0, 32(%rsp)
	movq	$0, 24(%rsp)
	movq	$0, 8(%rsp)
.Ltmp9:
	.cfi_escape 0x2e, 0x00
	leaq	32(%rsp), %rdi
	movl	$256, %esi                      # imm = 0x100
	callq	hipMalloc
.Ltmp10:
# %bb.6:
.Ltmp11:
	.cfi_escape 0x2e, 0x00
	leaq	24(%rsp), %rdi
	movl	$256, %esi                      # imm = 0x100
	callq	hipMalloc
.Ltmp12:
# %bb.7:
.Ltmp13:
	.cfi_escape 0x2e, 0x00
	leaq	8(%rsp), %rdi
	movl	$4096, %esi                     # imm = 0x1000
	callq	hipMalloc
.Ltmp14:
# %bb.8:
	movq	32(%rsp), %rdi
.Ltmp15:
	.cfi_escape 0x2e, 0x00
	movl	$256, %edx                      # imm = 0x100
	movq	%rbx, %rsi
	movl	$1, %ecx
	callq	hipMemcpy
.Ltmp16:
# %bb.9:
	movq	24(%rsp), %rdi
.Ltmp17:
	.cfi_escape 0x2e, 0x00
	movl	$256, %edx                      # imm = 0x100
	movq	%r14, %rsi
	movl	$1, %ecx
	callq	hipMemcpy
.Ltmp18:
# %bb.10:
	movq	8(%rsp), %rdi
.Ltmp19:
	.cfi_escape 0x2e, 0x00
	movl	$4096, %edx                     # imm = 0x1000
	xorl	%esi, %esi
	callq	hipMemset
.Ltmp20:
# %bb.11:
.Ltmp22:
	.cfi_escape 0x2e, 0x00
	movabsq	$4294967297, %rdi               # imm = 0x100000001
	movabsq	$4294967360, %rdx               # imm = 0x100000040
	movl	$1, %esi
	movl	$1, %ecx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	callq	__hipPushCallConfiguration
.Ltmp23:
# %bb.12:
	testl	%eax, %eax
	jne	.LBB1_15
# %bb.13:
	movq	32(%rsp), %rax
	movq	24(%rsp), %rcx
	movq	8(%rsp), %rdx
	movq	%rax, 104(%rsp)
	movq	%rcx, 96(%rsp)
	movq	%rdx, 88(%rsp)
	leaq	104(%rsp), %rax
	movq	%rax, 112(%rsp)
	leaq	96(%rsp), %rax
	movq	%rax, 120(%rsp)
	leaq	88(%rsp), %rax
	movq	%rax, 128(%rsp)
.Ltmp24:
	.cfi_escape 0x2e, 0x00
	leaq	72(%rsp), %rdi
	leaq	56(%rsp), %rsi
	leaq	48(%rsp), %rdx
	leaq	40(%rsp), %rcx
	callq	__hipPopCallConfiguration
.Ltmp25:
# %bb.14:
	movq	72(%rsp), %rsi
	movl	80(%rsp), %edx
	movq	56(%rsp), %rcx
	movl	64(%rsp), %r8d
.Ltmp26:
	.cfi_escape 0x2e, 0x10
	leaq	112(%rsp), %r9
	movl	$_Z22mfma_fp32_32x32x2_fp32PKfS0_Pf, %edi
	pushq	40(%rsp)
	.cfi_adjust_cfa_offset 8
	pushq	56(%rsp)
	.cfi_adjust_cfa_offset 8
	callq	hipLaunchKernel
	addq	$16, %rsp
	.cfi_adjust_cfa_offset -16
.Ltmp27:
.LBB1_15:
.Ltmp29:
	.cfi_escape 0x2e, 0x00
	callq	hipDeviceSynchronize
.Ltmp30:
# %bb.16:
	testl	%eax, %eax
	je	.LBB1_20
# %bb.17:
.Ltmp31:
	.cfi_escape 0x2e, 0x00
	movl	%eax, %edi
	callq	hipGetErrorString
.Ltmp32:
# %bb.18:
	movq	%r15, %r12
	.cfi_escape 0x2e, 0x00
	movl	$.L.str, %edi
	movq	%rax, %rsi
	xorl	%eax, %eax
	callq	printf
	movl	$1, %ebp
.LBB1_19:
	.cfi_escape 0x2e, 0x00
	movl	$4096, %esi                     # imm = 0x1000
	movq	16(%rsp), %rdi                  # 8-byte Reload
	callq	_ZdlPvm
	.cfi_escape 0x2e, 0x00
	movl	$4096, %esi                     # imm = 0x1000
	movq	%r12, %rdi
	callq	_ZdlPvm
	.cfi_escape 0x2e, 0x00
	movl	$256, %esi                      # imm = 0x100
	movq	%r14, %rdi
	callq	_ZdlPvm
	.cfi_escape 0x2e, 0x00
	movl	$256, %esi                      # imm = 0x100
	movq	%rbx, %rdi
	callq	_ZdlPvm
	movl	%ebp, %eax
	addq	$888, %rsp                      # imm = 0x378
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.LBB1_20:
	.cfi_def_cfa_offset 944
	movq	8(%rsp), %rsi
.Ltmp33:
	.cfi_escape 0x2e, 0x00
	movl	$4096, %edx                     # imm = 0x1000
	movq	%r15, %rdi
	movl	$2, %ecx
	callq	hipMemcpy
.Ltmp34:
# %bb.21:
	xorps	%xmm0, %xmm0
	xorl	%eax, %eax
	xorl	%ebp, %ebp
	movq	16(%rsp), %rdx                  # 8-byte Reload
	.p2align	4
.LBB1_22:                               # =>This Inner Loop Header: Depth=1
	movss	(%r15,%rax,4), %xmm1            # xmm1 = mem[0],zero,zero,zero
	cvtss2sd	%xmm1, %xmm1
	movss	(%rdx,%rax,4), %xmm2            # xmm2 = mem[0],zero,zero,zero
	cvtss2sd	%xmm2, %xmm2
	subsd	%xmm2, %xmm1
	andpd	.LCPI1_16(%rip), %xmm1
	xorl	%ecx, %ecx
	ucomisd	.LCPI1_17(%rip), %xmm1
	movaps	%xmm0, %xmm2
	movapd	%xmm1, %xmm0
	seta	%cl
	maxsd	%xmm2, %xmm0
	addl	%ecx, %ebp
	incq	%rax
	cmpq	$1024, %rax                     # imm = 0x400
	jne	.LBB1_22
# %bb.23:
	movq	%r15, %r12
	.cfi_escape 0x2e, 0x00
	movl	$.L.str.1, %edi
	movl	%ebp, %esi
	movl	$1024, %edx                     # imm = 0x400
	movb	$1, %al
	callq	printf
	testl	%ebp, %ebp
	je	.LBB1_29
# %bb.24:
	xorl	%r13d, %r13d
	xorl	%r15d, %r15d
	movapd	.LCPI1_16(%rip), %xmm4          # xmm4 = [NaN,NaN]
	movsd	.LCPI1_17(%rip), %xmm5          # xmm5 = [1.0E-3,0.0E+0]
	movl	$2, %ebp
	.p2align	4
.LBB1_25:                               # =>This Inner Loop Header: Depth=1
	movss	(%r12,%r13,4), %xmm0            # xmm0 = mem[0],zero,zero,zero
	cvtss2sd	%xmm0, %xmm0
	movq	16(%rsp), %rax                  # 8-byte Reload
	movss	(%rax,%r13,4), %xmm1            # xmm1 = mem[0],zero,zero,zero
	cvtss2sd	%xmm1, %xmm1
	movaps	%xmm0, %xmm2
	subsd	%xmm1, %xmm2
	movapd	%xmm2, %xmm3
	andpd	%xmm4, %xmm3
	ucomisd	%xmm5, %xmm3
	jbe	.LBB1_27
# %bb.26:                               #   in Loop: Header=BB1_25 Depth=1
	cvtsd2ss	%xmm2, %xmm2
	andps	.LCPI1_18(%rip), %xmm2
	cvtss2sd	%xmm2, %xmm2
	.cfi_escape 0x2e, 0x00
	movl	$.L.str.2, %edi
	movl	%r13d, %esi
	movb	$3, %al
	callq	printf
	movsd	.LCPI1_17(%rip), %xmm5          # xmm5 = [1.0E-3,0.0E+0]
	movapd	.LCPI1_16(%rip), %xmm4          # xmm4 = [NaN,NaN]
	incl	%r15d
.LBB1_27:                               #   in Loop: Header=BB1_25 Depth=1
	cmpq	$1022, %r13                     # imm = 0x3FE
	ja	.LBB1_19
# %bb.28:                               #   in Loop: Header=BB1_25 Depth=1
	incq	%r13
	cmpl	$10, %r15d
	jl	.LBB1_25
	jmp	.LBB1_19
.LBB1_29:
	movq	32(%rsp), %rdi
.Ltmp36:
	.cfi_escape 0x2e, 0x00
	callq	hipFree
.Ltmp37:
# %bb.30:
	movq	24(%rsp), %rdi
.Ltmp38:
	.cfi_escape 0x2e, 0x00
	callq	hipFree
.Ltmp39:
# %bb.31:
	xorl	%ebp, %ebp
	movq	8(%rsp), %rdi
.Ltmp40:
	.cfi_escape 0x2e, 0x00
	callq	hipFree
.Ltmp41:
	jmp	.LBB1_19
.LBB1_32:
.Ltmp42:
	jmp	.LBB1_40
.LBB1_33:
.Ltmp8:
	movq	%r15, %r12
	movq	%rax, %r13
	jmp	.LBB1_41
.LBB1_34:
.Ltmp5:
	movq	%rax, %r13
	jmp	.LBB1_42
.LBB1_35:
.Ltmp2:
	movq	%rax, %r13
	jmp	.LBB1_43
.LBB1_36:
.Ltmp28:
	jmp	.LBB1_39
.LBB1_37:
.Ltmp35:
	jmp	.LBB1_39
.LBB1_38:
.Ltmp21:
.LBB1_39:
	movq	%r15, %r12
.LBB1_40:
	movq	%rax, %r13
	.cfi_escape 0x2e, 0x00
	movl	$4096, %esi                     # imm = 0x1000
	movq	16(%rsp), %rdi                  # 8-byte Reload
	callq	_ZdlPvm
.LBB1_41:
	.cfi_escape 0x2e, 0x00
	movl	$4096, %esi                     # imm = 0x1000
	movq	%r12, %rdi
	callq	_ZdlPvm
.LBB1_42:
	.cfi_escape 0x2e, 0x00
	movl	$256, %esi                      # imm = 0x100
	movq	%r14, %rdi
	callq	_ZdlPvm
.LBB1_43:
	.cfi_escape 0x2e, 0x00
	movl	$256, %esi                      # imm = 0x100
	movq	%rbx, %rdi
	callq	_ZdlPvm
	.cfi_escape 0x2e, 0x00
	movq	%r13, %rdi
	callq	_Unwind_Resume@PLT
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table1:
.Lexception0:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	1                               # Call site Encoding = uleb128
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.uleb128 .Lfunc_begin0-.Lfunc_begin0    # >> Call Site 1 <<
	.uleb128 .Ltmp0-.Lfunc_begin0           #   Call between .Lfunc_begin0 and .Ltmp0
	.byte	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.uleb128 .Ltmp0-.Lfunc_begin0           # >> Call Site 2 <<
	.uleb128 .Ltmp1-.Ltmp0                  #   Call between .Ltmp0 and .Ltmp1
	.uleb128 .Ltmp2-.Lfunc_begin0           #     jumps to .Ltmp2
	.byte	0                               #   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           # >> Call Site 3 <<
	.uleb128 .Ltmp4-.Ltmp3                  #   Call between .Ltmp3 and .Ltmp4
	.uleb128 .Ltmp5-.Lfunc_begin0           #     jumps to .Ltmp5
	.byte	0                               #   On action: cleanup
	.uleb128 .Ltmp4-.Lfunc_begin0           # >> Call Site 4 <<
	.uleb128 .Ltmp6-.Ltmp4                  #   Call between .Ltmp4 and .Ltmp6
	.byte	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin0           # >> Call Site 5 <<
	.uleb128 .Ltmp7-.Ltmp6                  #   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin0           #     jumps to .Ltmp8
	.byte	0                               #   On action: cleanup
	.uleb128 .Ltmp7-.Lfunc_begin0           # >> Call Site 6 <<
	.uleb128 .Ltmp9-.Ltmp7                  #   Call between .Ltmp7 and .Ltmp9
	.byte	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin0           # >> Call Site 7 <<
	.uleb128 .Ltmp20-.Ltmp9                 #   Call between .Ltmp9 and .Ltmp20
	.uleb128 .Ltmp21-.Lfunc_begin0          #     jumps to .Ltmp21
	.byte	0                               #   On action: cleanup
	.uleb128 .Ltmp22-.Lfunc_begin0          # >> Call Site 8 <<
	.uleb128 .Ltmp27-.Ltmp22                #   Call between .Ltmp22 and .Ltmp27
	.uleb128 .Ltmp28-.Lfunc_begin0          #     jumps to .Ltmp28
	.byte	0                               #   On action: cleanup
	.uleb128 .Ltmp29-.Lfunc_begin0          # >> Call Site 9 <<
	.uleb128 .Ltmp34-.Ltmp29                #   Call between .Ltmp29 and .Ltmp34
	.uleb128 .Ltmp35-.Lfunc_begin0          #     jumps to .Ltmp35
	.byte	0                               #   On action: cleanup
	.uleb128 .Ltmp36-.Lfunc_begin0          # >> Call Site 10 <<
	.uleb128 .Ltmp41-.Ltmp36                #   Call between .Ltmp36 and .Ltmp41
	.uleb128 .Ltmp42-.Lfunc_begin0          #     jumps to .Ltmp42
	.byte	0                               #   On action: cleanup
	.uleb128 .Ltmp41-.Lfunc_begin0          # >> Call Site 11 <<
	.uleb128 .Lfunc_end1-.Ltmp41            #   Call between .Ltmp41 and .Lfunc_end1
	.byte	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	4                               # -- Begin function __hip_module_ctor
	.type	__hip_module_ctor,@function
__hip_module_ctor:                      # @__hip_module_ctor
	.cfi_startproc
# %bb.0:
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	__hip_gpubin_handle_87e791827ccce100(%rip), %rdi
	testq	%rdi, %rdi
	jne	.LBB2_2
# %bb.1:
	movl	$__hip_fatbin_wrapper, %edi
	callq	__hipRegisterFatBinary
	movq	%rax, %rdi
	movq	%rax, __hip_gpubin_handle_87e791827ccce100(%rip)
.LBB2_2:
	xorps	%xmm0, %xmm0
	movups	%xmm0, 16(%rsp)
	movups	%xmm0, (%rsp)
	movl	$_Z22mfma_fp32_32x32x2_fp32PKfS0_Pf, %esi
	movl	$.L__unnamed_1, %edx
	movl	$.L__unnamed_1, %ecx
	movl	$-1, %r8d
	xorl	%r9d, %r9d
	callq	__hipRegisterFunction
	movl	$__hip_module_dtor, %edi
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	jmp	atexit                          # TAILCALL
.Lfunc_end2:
	.size	__hip_module_ctor, .Lfunc_end2-__hip_module_ctor
	.cfi_endproc
                                        # -- End function
	.p2align	4                               # -- Begin function __hip_module_dtor
	.type	__hip_module_dtor,@function
__hip_module_dtor:                      # @__hip_module_dtor
	.cfi_startproc
# %bb.0:
	movq	__hip_gpubin_handle_87e791827ccce100(%rip), %rdi
	testq	%rdi, %rdi
	je	.LBB3_2
# %bb.1:
	pushq	%rax
	.cfi_def_cfa_offset 16
	callq	__hipUnregisterFatBinary
	movq	$0, __hip_gpubin_handle_87e791827ccce100(%rip)
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
.LBB3_2:
	retq
.Lfunc_end3:
	.size	__hip_module_dtor, .Lfunc_end3-__hip_module_dtor
	.cfi_endproc
                                        # -- End function
	.type	_Z22mfma_fp32_32x32x2_fp32PKfS0_Pf,@object # @_Z22mfma_fp32_32x32x2_fp32PKfS0_Pf
	.section	.rodata,"a",@progbits
	.globl	_Z22mfma_fp32_32x32x2_fp32PKfS0_Pf
	.p2align	3, 0x0
_Z22mfma_fp32_32x32x2_fp32PKfS0_Pf:
	.quad	_Z37__device_stub__mfma_fp32_32x32x2_fp32PKfS0_Pf
	.size	_Z22mfma_fp32_32x32x2_fp32PKfS0_Pf, 8

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"hipDeviceSynchronize error: %s\n"
	.size	.L.str, 32

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"max_abs_diff = %.6g, bad = %d / %d\n"
	.size	.L.str.1, 36

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"i=%d gpu=%g ref=%g diff=%g\n"
	.size	.L.str.2, 28

	.type	.L__unnamed_1,@object           # @0
.L__unnamed_1:
	.asciz	"_Z22mfma_fp32_32x32x2_fp32PKfS0_Pf"
	.size	.L__unnamed_1, 35

	.type	__hip_fatbin_wrapper,@object    # @__hip_fatbin_wrapper
	.section	.hipFatBinSegment,"a",@progbits
	.p2align	3, 0x0
__hip_fatbin_wrapper:
	.long	1212764230                      # 0x48495046
	.long	1                               # 0x1
	.quad	__hip_fatbin_87e791827ccce100
	.quad	0
	.size	__hip_fatbin_wrapper, 24

	.type	__hip_gpubin_handle_87e791827ccce100,@object # @__hip_gpubin_handle_87e791827ccce100
	.local	__hip_gpubin_handle_87e791827ccce100
	.comm	__hip_gpubin_handle_87e791827ccce100,8,8
	.section	.init_array,"aw",@init_array
	.p2align	3, 0x0
	.quad	__hip_module_ctor
	.type	__hip_cuid_87e791827ccce100,@object # @__hip_cuid_87e791827ccce100
	.bss
	.globl	__hip_cuid_87e791827ccce100
__hip_cuid_87e791827ccce100:
	.byte	0                               # 0x0
	.size	__hip_cuid_87e791827ccce100, 1

	.ident	"AMD clang version 20.0.0git (https://github.com/RadeonOpenCompute/llvm-project roc-7.1.0 25425 1b0eada6b0ee93e2e694c8c146d23fca90bc11c5)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _Z37__device_stub__mfma_fp32_32x32x2_fp32PKfS0_Pf
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym __hip_module_ctor
	.addrsig_sym __hip_module_dtor
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _Z22mfma_fp32_32x32x2_fp32PKfS0_Pf
	.addrsig_sym __hip_fatbin_87e791827ccce100
	.addrsig_sym __hip_fatbin_wrapper
	.addrsig_sym __hip_cuid_87e791827ccce100

# __CLANG_OFFLOAD_BUNDLE____END__ host-x86_64-unknown-linux-gnu-
