namespace ipc_fifo_core;

import std;

inline fn mode_valid(mode: i64) -> bool {
    return mode >= 384 && mode <= 511; // 0600..0777
}
