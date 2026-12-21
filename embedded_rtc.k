namespace embedded_rtc;

import std;
import .internal.embedded_rtc_core;

struct RtcDevice {
    osc_running:  bool = true,
    battery_lost: bool = false,
}

struct RtcTime {
    ok:         bool = false,
    rc:         i64  = 0,
    sec_of_day: i64  = 0,
}

inline fn rtc_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "RTC oscillator stopped or backup battery lost"; }
    return "RTC hour/minute/second register out of range";
}

inline fn read_time(rtc: const RtcDevice&, hour: i64, min: i64, sec: i64) -> RtcTime {
    if !rtc.osc_running || rtc.battery_lost {
        return RtcTime { ok: false, rc: 1, sec_of_day: 0 };
    }
    if !embedded_rtc_core::hms_valid(hour, min, sec) {
        return RtcTime { ok: false, rc: 2, sec_of_day: 0 };
    }
    return RtcTime { ok: true, rc: 0, sec_of_day: hour * 3600 + min * 60 + sec };
}
