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
    assert(render_shader::shader_diagnostic(0) == "ok");
    assert(render_shader::shader_diagnostic(1) == "unsupported_shader_stage");
    assert(render_shader::shader_diagnostic(2) == "empty_entry_point");
    assert(render_shader::shader_diagnostic(3) == "workgroup_invocations_exceeded");
    assert(render_shader::shader_diagnostic(99) == "unknown_error");
    var cov_s_1 = render_shader::ShaderSpec { stage: -1, wg_x: 16, wg_y: 16, wg_z: 1, registers: 24 };
    let cov_r_1 = render_shader::compile_shader("cs_main", cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_sp_2 = render_shader::ShaderSpec { stage: 2, wg_x: 16, wg_y: 16, wg_z: 1, registers: 24 };
    let cov_r_2 = render_shader::compile_shader("", cov_sp_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    print("E2E OK");
}
