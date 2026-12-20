import std;
import ipc_fifo from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let modes = [0, 384, 438, 600];
    let sizes = [-1, 0, 128, 5000];
    for mi in 0..4 {
        for peer in 0..2 {
            for si in 0..4 {
                let m = modes[mi];
                let sz = sizes[si];
                var p = ipc_fifo::create_fifo("p.fifo", m, peer == 1);
                let ok_create = m >= 384 && m <= 511;
                let wrc = if p.ok { ipc_fifo::write_msg(p, sz) } else { 1 };
                let exp = ok_create && peer == 1 && sz >= 0 && sz <= 4096;
                let actual = p.ok && wrc == 0;
                let post = if exp { p.next_seq == 2 && !p.closed } else { p.closed || !ok_create || sz < 0 || sz > 4096 };
                law(idx, exp, actual, post);
                idx += 1;
            }
        }
    }
}
