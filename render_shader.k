namespace render_shader;

import std;
import .internal.render_shader_core;

struct ShaderSpec {
    stage:     i64 = 0,
    wg_x:      i64 = 1,
    wg_y:      i64 = 1,
    wg_z:      i64 = 1,
    registers: i64 = 16,
}

struct ShaderArtifact {
    ok:          bool = false,
    rc:          i64  = 0,
    invocations: i64  = 0,
    digest:      i64  = 0,
}

inline fn shader_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported_shader_stage"; }
    if rc == 2 { return "empty_entry_point"; }
    if rc == 3 { return "workgroup_invocations_exceeded"; }
    return "unknown_error";
}

inline fn compile_shader(entry: const u8[:], req: ShaderSpec&) -> ShaderArtifact {
    if req.stage < 0 || req.stage > 2 {
        return ShaderArtifact { ok: false, rc: 1, .. };
    }
    if entry.len == 0 {
        return ShaderArtifact { ok: false, rc: 2, .. };
    }
    let inv = req.wg_x * req.wg_y * req.wg_z;
    if req.stage == 2 && (req.wg_x <= 0 || req.wg_y <= 0 || req.wg_z <= 0 || inv > 1024) {
        return ShaderArtifact { ok: false, rc: 3, .. };
    }
    return ShaderArtifact {
        ok:          true,
        rc:          0,
        invocations: if req.stage == 2 { inv } else { 1 },
        digest:      render_shader_core::hash_name(entry, req.stage),
    };
}
