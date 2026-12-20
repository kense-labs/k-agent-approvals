import std;
import agent_approvals from "..";

fn main() {
    let low = agent_approvals::request_approval(0, 0, false);
    assert(low.ok && low.allowed && low.needed == 0);
    let hi_wait = agent_approvals::request_approval(2, 1, false);
    assert(!hi_wait.ok && hi_wait.rc == 3 && !hi_wait.allowed && hi_wait.needed == 2);
    assert(agent_approvals::approvals_diagnostic(hi_wait.rc) == "pending required human approvals");

    let hi_ok = agent_approvals::request_approval(2, 2, false);
    assert(hi_ok.ok && hi_ok.allowed);
    print("E2E OK");
}
