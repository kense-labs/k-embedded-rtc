import std;
import embedded_rtc from "..";

fn main() {
    let d = embedded_rtc::RtcDevice { osc_running: true, battery_lost: false };
    let t = embedded_rtc::read_time(d, 1, 2, 3);
    assert(t.ok && t.sec_of_day == 3723);

    let lost = embedded_rtc::RtcDevice { osc_running: true, battery_lost: true };
    let bad = embedded_rtc::read_time(lost, 1, 2, 3);
    assert(!bad.ok && bad.rc == 1);
    assert(embedded_rtc::rtc_diagnostic(bad.rc) == "RTC oscillator stopped or backup battery lost");
    assert(embedded_rtc::rtc_diagnostic(99) == "RTC hour/minute/second register out of range");
    let e2 = embedded_rtc::read_time(d, 25, 0, 0);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
