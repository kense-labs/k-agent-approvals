import std;
import agent_approvals from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for risk in 0..4 {
        for app in 0..3 {
            for den in 0..2 {
                let res = agent_approvals::request_approval(risk, app, den == 1);
                let expected = risk <= 2 && den == 0 && app >= risk;
                let post = if expected {
                    res.rc == 0 && res.allowed && res.needed == risk
                } else {
                    res.rc > 0 && !res.allowed
                };
                law(idx, expected, res.ok, post);
                idx += 1;
            }
        }
    }
}
