import std;
import render_shader from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let wgs: i64[2] = [16, 64];
    for st in 0..4 {
        for wi in 0..2 {
            for ent in 0..2 {
                let wg = wgs[wi];
                let entry = if ent == 1 { "main" } else { "" };
                var sp = render_shader::ShaderSpec { stage: st, wg_x: wg, wg_y: 32, wg_z: 1, registers: 16 };
                let res = render_shader::compile_shader(entry, sp);
                let exp = (st <= 2) && (ent == 1) && (st != 2 || wg * 32 <= 1024);
                let post = if exp {
                    res.rc == 0 && res.digest > 0
                } else {
                    res.rc > 0 && res.digest == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
