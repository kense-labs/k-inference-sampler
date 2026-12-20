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
    print("E2E OK");
}
