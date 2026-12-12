FUNC_PROTO = """\
#include "vendor/unity.h"

#include <stdint.h>

extern uint64_t square(int32_t number);
extern uint64_t total(void);

// Unity's 64-bit assertions are not enabled on RV32, so compare the high and low halves.
#define ASSERT_EQUAL_UINT64(expected, actual)                                                          \\
    do {                                                                                               \\
        uint64_t expected_value = (expected);                                                          \\
        uint64_t actual_value = (actual);                                                              \\
        TEST_ASSERT_EQUAL_HEX32_MESSAGE((uint32_t)(expected_value >> 32), (uint32_t)(actual_value >> 32), \\
                                        "high half");                                                  \\
        TEST_ASSERT_EQUAL_HEX32_MESSAGE((uint32_t)expected_value, (uint32_t)actual_value, "low half"); \\
    } while (0)
"""


def gen_func_body(prop, inp, expected):
    if isinstance(expected, dict):
        expected = 0
    if prop == "total":
        call = "total()"
    else:
        call = f"{prop}({inp['square']})"
    return f"ASSERT_EQUAL_UINT64(UINT64_C({expected}), {call});\n"
