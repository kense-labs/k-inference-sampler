import std;
import inference_sampler from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let logits = [0.0, 3.0, 1.0];
    let temps = [-0.5, 0.0, 1.0];
    for ti in 0..3 {
        let temp = temps[ti];
        for k in 0..4 {
            let res = inference_sampler::sample_token(logits[..], temp, k, 0.2);
            let expected = temp >= 0.0 && k >= 1 && k <= 3;
            let post = if expected {
                res.rc == 0 && res.token_id >= 0 && res.token_id < 3 && res.prob > 0.0 && res.prob <= 1.0 && (temp != 0.0 || res.token_id == 1)
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
