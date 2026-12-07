/* SPDX-License-Identifier: Apache-2.0
 * Copyright (c) 2026 Alexander Stephen Donahue
 *
 * libfuzzer harness (Build Standard v1.2.0 B15/B16) fuzzing:
 *   1. Link 2 n=2 5-square SOS identity (all real q, traceless A, arbitrary B)
 *   2. Link 5 proposal_vote.py:159 patched equivalence (qualifies_fixed == qualifies_spec)
 *
 * Build with libFuzzer + ASan/UBSan (Linux/Clang):
 *   clang -std=c11 -g -O1 -fsanitize=fuzzer,address,undefined oracles/c_asm/fuzz_chain.c -o fuzz_chain
 * Build standalone smoke test (any C11 compiler):
 *   gcc -std=c11 -Wall -Wextra -O2 -DSTANDALONE_SMOKE oracles/c_asm/fuzz_chain.c -o fuzz_smoke
 */
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

static int64_t sq64(int64_t x) { return x * x; }

static int check_link2_dim2_sos(int8_t a00, int8_t a01, int8_t a10,
                                int8_t b00, int8_t b01, int8_t b10, int8_t b11,
                                int8_t q) {
    int64_t A[2][2] = {{a00, a01}, {a10, -a00}};
    int64_t B[2][2] = {{b00, b01}, {b10, b11}};
    int64_t qv = q;
    int64_t normA = 0, normB = 0, normC = 0;
    for (int i = 0; i < 2; ++i) {
        for (int j = 0; j < 2; ++j) {
            normA += sq64(A[i][j]);
            normB += sq64(B[i][j]);
            int64_t ab = A[i][0] * B[0][j] + A[i][1] * B[1][j];
            int64_t ba = B[i][0] * A[0][j] + B[i][1] * A[1][j];
            normC += sq64(ab - qv * ba);
        }
    }
    int64_t lhs = (1 + qv * qv) * normA * normB;
    return lhs >= normC;
}

static int check_link5_patch(uint8_t days, uint8_t flags) {
    int strict = (flags & 1) != 0;
    int is_maint = (flags & 2) != 0;
    int has_merged = (flags & 4) != 0;
    int spec = is_maint ? 1 : (!strict ? has_merged : (days >= 60 && has_merged));
    int fixed = is_maint ? 1 : (!strict ? has_merged : (days < 60 ? 0 : has_merged));
    return spec == fixed;
}

int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size) {
    if (size < 10) return 0;
    if (!check_link2_dim2_sos((int8_t)data[0], (int8_t)data[1], (int8_t)data[2],
                              (int8_t)data[3], (int8_t)data[4], (int8_t)data[5],
                              (int8_t)data[6], (int8_t)data[7])) {
        abort();
    }
    if (!check_link5_patch(data[8], data[9])) {
        abort();
    }
    return 0;
}

#ifdef STANDALONE_SMOKE
#include <stdio.h>
int main(void) {
    uint8_t buf[10];
    uint64_t s = 0x9E3779B97F4A7C15ULL;
    for (int i = 0; i < 10000; ++i) {
        for (int k = 0; k < 10; ++k) {
            s ^= s >> 12; s ^= s << 25; s ^= s >> 27;
            buf[k] = (uint8_t)((s * 0x2545F4914F6CDD1DULL) >> 56);
        }
        LLVMFuzzerTestOneInput(buf, sizeof(buf));
    }
    printf("fuzz_chain STANDALONE_SMOKE: 10000 inputs PASS\n");
    return 0;
}
#endif
