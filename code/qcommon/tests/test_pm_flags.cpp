/*
===========================================================================
Copyright (C) 2026 the OpenMoHAA team

This file is part of OpenMoHAA source code.

OpenMoHAA source code is free software; you can redistribute it
and/or modify it under the terms of the GNU General Public License as
published by the Free Software Foundation; either version 2 of the License,
or (at your option) any later version.
===========================================================================
*/

// AA 1.11 clients must get pm_flags in their own bit layout, or they predict
// a crouch with the wrong box. The ver_6 converters are static, so the
// source is included directly.

#include "../bg_compat.cpp"

#include <cstdio>
#include <initializer_list>

cvar_t *com_protocol;

static int failures;

#define CHECK_FLAGS(value, expected)                                                         \
    do {                                                                                     \
        unsigned got = (value);                                                              \
        if (got != (unsigned)(expected)) {                                                   \
            fprintf(stderr, "FAIL %s:%d: %s = 0x%x, want 0x%x\n", __FILE__, __LINE__, #value, \
                    got, (unsigned)(expected));                                              \
            failures++;                                                                      \
        }                                                                                    \
    } while (0)

int main()
{
    cvar_t protocol = {};

    protocol.integer = PROTOCOL_MOH;
    com_protocol     = &protocol;
    failures         = 0;

    // Changed in MoH Arena: the fork's bg_compat.cpp also sends view prone on AA bit 3 and reads it back from
    //  there, for the servers and clients built before bit 1 was kept (see CPT_NormalizePlayerStateFlags_ver_6).
    //  Upstream's checks below expect bit 3 to carry nothing; the ones marked MoH Arena expect it.
    //
    // The 54-high crouch: stock ClientMove sets 0x3 and PM_CheckDuck wants
    // (flags & 3) == 3. (MoH Arena: and bit 3, 0x8.)
    CHECK_FLAGS(CPT_DenormalizePlayerStateFlags(0x3), 0xb);
    // Height 20: view prone alone, 0x2. (MoH Arena: and bit 3, 0x8.)
    CHECK_FLAGS(CPT_DenormalizePlayerStateFlags(0x2), 0xa);
    // The 60-high crouch: ducked alone.
    CHECK_FLAGS(CPT_DenormalizePlayerStateFlags(0x1), 0x1);

    // Bits 2-12 still shift by two: stock's 0x40, 0x800 and 0x1000 are
    // PMF_NO_PREDICTION (bit 4), PMF_VIEW_DUCK_RUN (bit 9) and
    // PMF_VIEW_JUMP_START (bit 10).
    CHECK_FLAGS(CPT_DenormalizePlayerStateFlags(1 << 4), 0x40);
    CHECK_FLAGS(CPT_DenormalizePlayerStateFlags(1 << 9), 0x800);
    CHECK_FLAGS(CPT_DenormalizePlayerStateFlags(1 << 10), 0x1000);
    CHECK_FLAGS(CPT_DenormalizePlayerStateFlags(1 << 12), 1 << 14);
    // Bits from 15 up pass through.
    CHECK_FLAGS(CPT_DenormalizePlayerStateFlags(1 << 15), 1 << 15);

    // Receiving: a stock server's 0x3 reads as the 54-high crouch.
    CHECK_FLAGS(CPT_NormalizePlayerStateFlags(0x3), 0x3);
    CHECK_FLAGS(CPT_NormalizePlayerStateFlags(0x2), 0x2);
    CHECK_FLAGS(CPT_NormalizePlayerStateFlags(0x40), 1 << 4);
    CHECK_FLAGS(CPT_NormalizePlayerStateFlags(0x800), 1 << 9);
    CHECK_FLAGS(CPT_NormalizePlayerStateFlags(0x1000), 1 << 10);
    // AA bit 2 has no Spearhead meaning and is dropped. (MoH Arena: bit 3 reads as view prone, 0x2.)
    CHECK_FLAGS(CPT_NormalizePlayerStateFlags(0x4), 0);
    CHECK_FLAGS(CPT_NormalizePlayerStateFlags(0x8), 0x2);

    // Every flag the game sets survives the round trip.
    for (int i = 0; i < 32; i++) {
        unsigned flag = 1u << i;
        if (i == 13 || i == 14) {
            // Spearhead bits 13 and 14 have no AA bit.
            continue;
        }
        CHECK_FLAGS(CPT_NormalizePlayerStateFlags(CPT_DenormalizePlayerStateFlags(flag)), flag);
    }

    // Every combination of the low 15 bits, with the high bits both clear
    // and set. Check each direction against the wire layout independently.
    for (unsigned high : {0u, 0xffff8000u}) {
        for (unsigned low = 0; low < (1u << 15); low++) {
            const unsigned flags = high | low;
            const unsigned kept  = high | (low & 3u);
            // MoH Arena: AA bit 3 also reads as bit 1, and bit 1 also goes out on AA bit 3
            CHECK_FLAGS(CPT_NormalizePlayerStateFlags(flags), kept | ((low >> 4) << 2) | ((low >> 2) & 2u));
            CHECK_FLAGS(CPT_DenormalizePlayerStateFlags(flags), kept | (((low >> 2) & 2047u) << 4) | ((low & 2u) << 2));
        }
    }

    if (failures) {
        fprintf(stderr, "%d failure(s)\n", failures);
        return 1;
    }

    printf("pm_flags: all checks passed\n");
    return 0;
}
