import std;
import dsp_fft from "..";

fn main() {
    let imp: i64[4] = [10, 0, 0, 0];
    let r = dsp_fft::transform(imp[..]);
    assert(r.ok && r.dc_bin == 10 && r.nyquist_bin == 10 && r.energy == 100);

    let bad: i64[3] = [1, 2, 3];
    let e = dsp_fft::transform(bad[..]);
    assert(!e.ok && e.rc == 1);
    assert(dsp_fft::fft_diagnostic(e.rc) == "window_length_not_power_of_two");

    let alt: i64[4] = [5, -5, 5, -5];
    let r2 = dsp_fft::transform(alt[..]);
    assert(r2.ok && r2.dc_bin == 0 && r2.nyquist_bin == 20);
    assert(dsp_fft::fft_diagnostic(0) == "ok");
    assert(dsp_fft::fft_diagnostic(1) == "window_length_not_power_of_two");
    assert(dsp_fft::fft_diagnostic(99) == "unknown_error");
    let p2: i64[2] = [3, 1];
    let r3 = dsp_fft::transform(p2[..]);
    assert(r3.ok && r3.dc_bin == 4 && r3.nyquist_bin == 2 && r3.energy == 10);
    print("E2E OK");
}
