namespace agent_approvals_core;

import std;

inline fn required_approvals(risk: i64) -> i64 {
    if risk == 0 { return 0; }
    if risk == 1 { return 1; }
    return 2;
}
