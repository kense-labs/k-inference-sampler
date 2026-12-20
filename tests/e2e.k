import std;
import math;
import inference_sampler from "..";

fn main() {
    let logits = [0.1, 2.5, 1.0, -0.5];
    let g = inference_sampler::sample_token(logits[..], 0.0, 2, 0.5);
    assert(g.ok && g.token_id == 1 && abs(g.prob - 1.0) < 1.0e-12);
    let s = inference_sampler::sample_token(logits[..], 1.0, 2, 0.99);
    assert(s.ok && (s.token_id == 1 || s.token_id == 2) && s.prob > 0.0 && s.prob <= 1.0);

    let bad = inference_sampler::sample_token(logits[..], -1.0, 2, 0.5);
    assert(!bad.ok && bad.rc == 1);
    assert(inference_sampler::sampler_diagnostic(bad.rc) == "invalid logits, temperature, top_k, or u in [0,1)");

    var empty_l: f64[>..] = [];
    let b0 = inference_sampler::sample_token(empty_l[..], 1.0, 1, 0.5);
    assert(!b0.ok && b0.rc == 1);
    let s0 = inference_sampler::sample_token(logits[..], 1.0, 2, 0.01);
    assert(s0.ok && s0.token_id == 1);
    assert(inference_sampler::sampler_diagnostic(0) == "ok");
    print("E2E OK");
}
