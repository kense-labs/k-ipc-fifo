import std;
import ipc_fifo from "..";

fn main() {
    var p = ipc_fifo::create_fifo("/tmp/k.fifo", 384, true);
    assert(p.ok && !p.closed);
    assert(ipc_fifo::write_msg(p, 0) == 0);
    assert(ipc_fifo::write_msg(p, 2048) == 0 && p.next_seq == 3);

    p.peer_alive = false;
    assert(ipc_fifo::write_msg(p, 16) == 2 && p.closed);
    assert(ipc_fifo::fifo_diagnostic(2) == "broken FIFO pipe: peer disconnected");
    let e1 = ipc_fifo::create_fifo("", 384, true);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
