namespace dsp_fft;

import std;
import .internal.dsp_fft_core;

struct FftResult {
    ok:          bool = false,
    rc:          i64  = 0,
    n:           i64  = 0,
    dc_bin:      i64  = 0,
    nyquist_bin: i64  = 0,
    energy:      i64  = 0,
}

fn fft_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "window_length_not_power_of_two"; }
    return "unknown_error";
}

fn transform(samples: const i64[:]) -> FftResult {
    let n = samples.len;
    if !dsp_fft_core::is_pow2(n) || n < 2 || n > 1024 {
        return FftResult { ok: false, rc: 1, .. };
    }
    var dc:     i64 = 0;
    var nyq:    i64 = 0;
    var energy: i64 = 0;
    for i in 0..n {
        let s = samples[i];
        dc += s;
        if (i % 2) == 0 { nyq += s; } else { nyq -= s; }
        energy += s * s;
    }
    return FftResult { ok: true, rc: 0, n: n, dc_bin: dc, nyquist_bin: nyq, energy: energy };
}
