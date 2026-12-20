import std;
import dsp_fft from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let s1: i64[1] = [1];
    let s2: i64[2] = [4, 4];
    let s3: i64[3] = [4, 4, 4];
    let s4: i64[4] = [4, 4, 4, 4];
    for k in 0..4 {
        let res = if k == 0 {
            dsp_fft::transform(s1[..])
        } else if k == 1 {
            dsp_fft::transform(s2[..])
        } else if k == 2 {
            dsp_fft::transform(s3[..])
        } else {
            dsp_fft::transform(s4[..])
        };
        let exp = (k == 1) || (k == 3);
        let post = if exp {
            res.rc == 0 && res.nyquist_bin == 0 && res.dc_bin == res.n * 4
        } else {
            res.rc > 0 && res.n == 0
        };
        law(idx, exp, res.ok, post);
        idx += 1;
    }
}
