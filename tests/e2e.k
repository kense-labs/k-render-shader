import std;
import render_shader from "..";

fn main() {
    var cs = render_shader::ShaderSpec { stage: 2, wg_x: 16, wg_y: 16, wg_z: 1, registers: 24 };
    let r = render_shader::compile_shader("cs_main", cs);
    assert(r.ok && r.invocations == 256 && r.digest > 0);

    var bad = render_shader::ShaderSpec { stage: 2, wg_x: 32, wg_y: 64, wg_z: 1, registers: 24 };
    let e = render_shader::compile_shader("cs_main", bad);
    assert(!e.ok && e.rc == 3);
    assert(render_shader::shader_diagnostic(e.rc) == "workgroup_invocations_exceeded");
    print("E2E OK");
}
