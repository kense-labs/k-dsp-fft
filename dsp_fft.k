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

inline fn fft_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "window_length_not_power_of_two"; }
    return "unknown_error";
}

simd fn reduce4(s: const i64[:], q: i64, out_dc: i64&, out_nyq: i64&, out_e: i64&) {
    var dc0:  i64 = 0; var dc1: i64 = 0;
    var nyq0: i64 = 0; var nyq1: i64 = 0;
    var e0:   i64 = 0; var e1: i64 = 0; var e2: i64 = 0; var e3: i64 = 0;
    for k in 0..q {
        let base = k << 2;
        let a = s[base]; let b = s[base + 1]; let c = s[base + 2]; let d = s[base + 3];
        dc0 += a + b; dc1 += c + d;
        nyq0 += a - b; nyq1 += c - d;
        e0 += a * a; e1 += b * b; e2 += c * c; e3 += d * d;
    }
    out_dc = dc0 + dc1; out_nyq = nyq0 + nyq1; out_e = e0 + e1 + e2 + e3;
}

inline fn transform(samples: const i64[:]) -> FftResult {
    let n = samples.len;
    if !dsp_fft_core::is_pow2(n) || n < 2 || n > 1024 {
        return FftResult { ok: false, rc: 1, .. };
    }
    if n == 2 {
        let a = samples[0]; let b = samples[1];
        return FftResult { ok: true, rc: 0, n: 2, dc_bin: a + b, nyquist_bin: a - b, energy: a * a + b * b };
    }
    let q = n >> 2;
    var dc: i64 = 0; var nyq: i64 = 0; var energy: i64 = 0;
    reduce4(samples[0..q * 4], q, dc, nyq, energy);
    return FftResult { ok: true, rc: 0, n: n, dc_bin: dc, nyquist_bin: nyq, energy: energy };
}
