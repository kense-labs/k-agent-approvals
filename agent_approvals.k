namespace agent_approvals;

import std;
import .internal.agent_approvals_core;

struct ApprovalVerdict {
    ok:      bool = false,
    rc:      i64  = 0,
    allowed: bool = false,
    needed:  i64  = 0,
}

inline fn approvals_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid risk tier (0..2) or negative approvals"; }
    if rc == 2 { return "action explicitly denied by reviewer"; }
    return "pending required human approvals";
}

// risk: 0=low(auto), 1=medium(1 approval), 2=high(2 approvals)
inline fn request_approval(risk: i64, approvals: i64, denied: bool) -> ApprovalVerdict {
    if risk < 0 || risk > 2 || approvals < 0 {
        return ApprovalVerdict { ok: false, rc: 1, .. };
    }
    let need = agent_approvals_core::required_approvals(risk);
    if denied {
        return ApprovalVerdict { ok: false, rc: 2, allowed: false, needed: need };
    }
    if approvals < need {
        return ApprovalVerdict { ok: false, rc: 3, allowed: false, needed: need };
    }
    return ApprovalVerdict { ok: true, rc: 0, allowed: true, needed: need };
}
