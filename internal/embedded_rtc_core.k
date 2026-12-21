namespace embedded_rtc_core;

import std;

inline fn hms_valid(h: i64, m: i64, s: i64) -> bool {
    return h >= 0 && h <= 23 && m >= 0 && m <= 59 && s >= 0 && s <= 59;
}
