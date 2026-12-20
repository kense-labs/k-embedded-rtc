import std;
import embedded_rtc from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let hs = [0, 23, 24];
    let ss = [0, 59, 60];
    for osc in 0..2 {
        for bat in 0..2 {
            for hi in 0..3 {
                for si in 0..3 {
                    let h = hs[hi];
                    let s = ss[si];
                    let d = embedded_rtc::RtcDevice { osc_running: osc == 1, battery_lost: bat == 1 };
                    let exp = osc == 1 && bat == 0 && h <= 23 && s <= 59;
                    let r = embedded_rtc::read_time(d, h, 30, s);
                    let post = if exp { r.rc == 0 && r.sec_of_day == h * 3600 + 1800 + s } else { r.rc > 0 && r.sec_of_day == 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
