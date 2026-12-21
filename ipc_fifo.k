namespace ipc_fifo;

import std;
import .internal.ipc_fifo_core;

struct FifoPipe {
    ok:         bool = false,
    rc:         i64  = 0,
    mode:       i64  = 0,
    peer_alive: bool = false,
    closed:     bool = true,
    next_seq:   i64  = 1,
}

inline fn fifo_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid FIFO path or permission mode"; }
    return "broken FIFO pipe: peer disconnected";
}

inline fn create_fifo(path: const u8[:], mode: i64, peer_alive: bool) -> FifoPipe {
    if path.len == 0 || !ipc_fifo_core::mode_valid(mode) {
        return FifoPipe { ok: false, rc: 1, .. };
    }
    return FifoPipe { ok: true, rc: 0, mode: mode, peer_alive: peer_alive, closed: false, next_seq: 1 };
}

inline fn write_msg(p: FifoPipe&, bytes: i64) -> i64 {
    if bytes < 0 || bytes > 4096 { return 1; }
    if !p.peer_alive || p.closed {
        p.closed = true;
        return 2;
    }
    p.next_seq += 1;
    return 0;
}
