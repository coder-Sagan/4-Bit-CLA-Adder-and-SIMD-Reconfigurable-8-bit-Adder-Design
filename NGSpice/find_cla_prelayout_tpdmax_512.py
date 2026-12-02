import subprocess
import numpy as np

VDD = 1.8
T_VEC = 0.8e-9   # 0.8 ns per vector
TR = 0.05e-9     # 50 ps input rise/fall time

# 1. Exact same 9-bit Gray code (all 512 states) + multi-bit & handout stress pairs
gray = [i ^ (i >> 1) for i in range(512)]
seq = gray + [gray[0]]

stress_pairs = [
    (0b0000_0000_0, 0b1111_1111_1),
    (0b1111_1111_1, 0b0000_0000_0),
    (0b1111_0000_0, 0b1111_0000_1),
    (0b1111_0000_1, 0b1111_0000_0),
    (0b0101_1010_0, 0b1010_0101_1),
    (0b1010_0101_1, 0b0101_1010_0),
    (0b0000_1111_0, 0b0001_1111_0),
    (0b0001_1111_0, 0b0000_1111_0),
    (0b1111_0000_0, 0b1111_0001_0),
    (0b1111_0001_0, 0b1111_0000_0),
]
for v1, v2 in stress_pairs:
    seq.extend([v1, v2])

# Bit order: [a3, a2, a1, a0, b3, b2, b1, b0, cin]
pin_names = ["a3", "a2", "a1", "a0", "b3", "b2", "b1", "b0", "cin"]
pwl_lines = []
for bit_idx, pin in enumerate(pin_names):
    shift = 8 - bit_idx
    init_val = ((seq[0] >> shift) & 1) * VDD
    pts = [f"0n {init_val:.1f}"]
    prev = (seq[0] >> shift) & 1
    for k in range(1, len(seq)):
        curr = (seq[k] >> shift) & 1
        if curr != prev:
            t0 = k * T_VEC
            pts.append(f"{t0*1e9:.4f}n {prev*VDD:.1f}")
            pts.append(f"{(t0+TR)*1e9:.4f}n {curr*VDD:.1f}")
            prev = curr
    node = "c0" if pin == "cin" else pin
    pwl_lines.append(f"V{pin} {node}_drv gnd PWL({' '.join(pts)})")
    pwl_lines.append(f"R{pin} {node}_drv {node} 50")

t_stop = len(seq) * T_VEC
tb = f"""* Exhaustive All-512-State + Stress Vector Pre-Layout CLA Delay Sweep
.include TSMC_180nm.txt
.include cla_or.sp

.options method=gear maxord=2 reltol=2e-3 abstol=1e-10 vntol=1e-5 cshunt=1e-16 itl4=200
.param SUPPLY=1.8
.param LAMBDA=0.09u
.param width_P={{20*LAMBDA}}
.param width_N={{10*LAMBDA}}
.global gnd vdd

Vdd vdd_src gnd 'SUPPLY'
Rvdd vdd_src vdd 1m

{chr(10).join(pwl_lines)}

* Instantiate Pre-Layout 4-Bit CLA Subcircuit (from cla_or.sp)
Xcla s0 s1 s2 s3 c4 a0 a1 a2 a3 b0 b1 b2 b3 c0 vdd gnd cla_4bit

* Subcircuit for Required Load Inverter (Wp = 20*LAMBDA, Wn = 10*LAMBDA)
.subckt load_inv out in vdd gnd
    M1 out in gnd gnd CMOSN W={{width_N}} L={{2*LAMBDA}}
    + AS={{5*width_N*LAMBDA}} PS={{10*LAMBDA+2*width_N}} AD={{5*width_N*LAMBDA}} PD={{10*LAMBDA+2*width_N}}
    M2 out in vdd vdd CMOSP W={{width_P}} L={{2*LAMBDA}}
    + AS={{5*width_P*LAMBDA}} PS={{10*LAMBDA+2*width_P}} AD={{5*width_P*LAMBDA}} PD={{10*LAMBDA+2*width_P}}
.ends load_inv

Xload_s0 s0_bar s0 vdd gnd load_inv
Xload_s1 s1_bar s1 vdd gnd load_inv
Xload_s2 s2_bar s2 vdd gnd load_inv
Xload_s3 s3_bar s3 vdd gnd load_inv
Xload_c4 c4_bar c4 vdd gnd load_inv

.save v(a0) v(a1) v(a2) v(a3) v(b0) v(b1) v(b2) v(b3) v(c0) v(s0) v(s1) v(s2) v(s3) v(c4)
.tran 2p {t_stop*1e9:.2f}n

.control
run
set wr_singlescale
set wr_vecnames
wrdata cla_prelayout_512_wave.txt v(a0) v(a1) v(a2) v(a3) v(b0) v(b1) v(b2) v(b3) v(c0) v(s0) v(s1) v(s2) v(s3) v(c4)
quit
.endc
.end
"""

with open("cla_prelayout_all512_tb.sp", "w") as f:
    f.write(tb)

print(f"Running Pre-Layout NGSPICE across {len(seq)-1} transitions ({t_stop*1e9:.1f} ns)...")
subprocess.run(["ngspice", "-b", "cla_prelayout_all512_tb.sp"], check=True)

data = np.loadtxt("cla_prelayout_512_wave.txt", skiprows=1)
t = data[:, 0]
sigs = {name: data[:, i+1] for i, name in enumerate(
    ["a0","a1","a2","a3","b0","b1","b2","b3","c0","s0","s1","s2","s3","c4"]
)}

def cross_time(t_arr, v_arr, t_start, t_end, v_th=0.9, require_logic_change=False):
    mask = (t_arr >= t_start) & (t_arr <= t_end)
    ts, vs = t_arr[mask], v_arr[mask]
    if len(vs) < 2:
        return None
    if require_logic_change and ((vs[0] < v_th) == (vs[-1] < v_th)):
        return None
    diff = vs - v_th
    idx = np.where(diff[:-1] * diff[1:] <= 0)[0]
    if len(idx) == 0:
        return None
    i = idx[-1]
    if vs[i+1] == vs[i]:
        return ts[i]
    return ts[i] + (v_th - vs[i]) / (vs[i+1] - vs[i]) * (ts[i+1] - ts[i])

def fmt_vec(v):
    return f"A={(v>>5)&0xF:04b} B={(v>>1)&0xF:04b} Cin={v&1}"

def expected_bits(v):
    total = ((v >> 5) & 0xF) + ((v >> 1) & 0xF) + (v & 1)
    return [(total >> b) & 1 for b in range(5)]

func_errors = 0
results = []
out_pins = ["s0", "s1", "s2", "s3", "c4"]

for k in range(len(seq)):
    v_curr = seq[k]
    t_sample = (k + 0.90) * T_VEC
    idx_s = np.searchsorted(t, t_sample)
    if idx_s < len(t):
        exp = expected_bits(v_curr)
        got = [1 if sigs[p][idx_s] > 0.9 else 0 for p in out_pins]
        if got != exp:
            func_errors += 1

    if k == 0 or seq[k-1] == v_curr:
        continue
    v_prev = seq[k-1]
    t0 = k * T_VEC
    t1 = t0 + 0.92 * T_VEC

    in_times = []
    for p in ["a0","a1","a2","a3","b0","b1","b2","b3","c0"]:
        tc = cross_time(t, sigs[p], t0 - 10e-12, t0 + TR + 30e-12, require_logic_change=True)
        if tc is not None:
            in_times.append(tc)
    t_in = min(in_times) if in_times else (t0 + 0.5 * TR)

    for out_p in out_pins:
        tc = cross_time(t, sigs[out_p], t0 - 10e-12, t1, require_logic_change=True)
        if tc is not None:
            delay_ps = (tc - t_in) * 1e12
            results.append((delay_ps, out_p, v_prev, v_curr))

results.sort(reverse=True, key=lambda x: x[0])
print(f"\nPre-Layout Functional Verification (all 512 states + stress): {len(seq) - func_errors}/{len(seq)} PASSED ({func_errors} errors)")
print("\n=== TOP 10 WORST-CASE PRE-LAYOUT CLA DELAYS (ALL 512 STATES + STRESS) ===")
for rank, (d_ps, out_p, vp, vc) in enumerate(results[:10], 1):
    print(f"#{rank:2d}: {d_ps:7.2f} ps | Out={out_p:2s} | {fmt_vec(vp)}  -->  {fmt_vec(vc)}")
