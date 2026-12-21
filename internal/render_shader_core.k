namespace render_shader_core;

import std;

inline fn hash_name(name: const u8[:], stage: i64) -> i64 {
    var h: i64 = 2166136261 + stage * 31;
    for i in 0..name.len {
        h = (h * 131 + (name[i] as i64)) % 1000000007;
    }
    return h;
}
