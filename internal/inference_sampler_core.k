namespace inference_sampler_core;

import std;

fn sort_indices_desc(logits: const f64[:], order: i64[:], n: i64) {
    for i in 0..n { order[i] = i; }
    for i in 0..n {
        for j in (i + 1)..n {
            if logits[order[j]] > logits[order[i]] {
                let t = order[i]; order[i] = order[j]; order[j] = t;
            }
        }
    }
}
