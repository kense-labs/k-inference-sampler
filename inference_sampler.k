namespace inference_sampler;

import std;
import math;
import .internal.inference_sampler_core;

struct SampleToken {
    ok:       bool = false,
    rc:       i64  = 0,
    token_id: i64  = -1,
    prob:     f64  = 0.0,
}

inline fn sampler_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid logits, temperature, top_k, or u in [0,1)";
}

inline fn sample_token(logits: const f64[:], temp: f64, top_k: i64, u: f64) -> SampleToken {
    let n = logits.len;
    if n < 1 || n > 16 {
        return SampleToken { ok: false, rc: 1, .. };
    }
    if temp < 0.0 || top_k < 1 || top_k > n || u < 0.0 || u >= 1.0 {
        return SampleToken { ok: false, rc: 1, .. };
    }
    var ll: f64[16] = [0.0; 16];
    for i in 0..n { ll[i & 15] = logits[i]; }
    var order: i64[16] = [0; 16];
    inference_sampler_core::sort_indices_desc(ll, order, n);
    if temp == 0.0 {
        return SampleToken { ok: true, rc: 0, token_id: order[0], prob: 1.0 };
    }
    let mx = ll[order[0] & 15];
    var probs: f64[16] = [0.0; 16];
    var sum = 0.0;
    for i in 0..top_k {
        probs[i & 15] = exp((ll[order[i & 15] & 15] - mx) / temp);
        sum += probs[i & 15];
    }
    var cdf = 0.0;
    for i in 0..(top_k - 1) {
        let p = probs[i] / sum;
        cdf += p;
        if u < cdf {
            return SampleToken { ok: true, rc: 0, token_id: order[i], prob: p };
        }
    }
    return SampleToken { ok: true, rc: 0, token_id: order[top_k - 1], prob: probs[top_k - 1] / sum };
}
