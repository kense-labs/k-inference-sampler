namespace inference_sampler_core;

import std;

inline fn sort_indices_desc(logits: const f64[16]&, order: i64[16]&, n: i64) {
    for i in 0..n { order[i & 15] = i; }
    for i in 1..n {
        let key = order[i & 15];
        let kl = logits[key & 15];
        var j = i - 1;
        while j >= 0 && logits[order[j & 15] & 15] < kl {
            order[(j + 1) & 15] = order[j & 15];
            j -= 1;
        }
        order[(j + 1) & 15] = key;
    }
}
