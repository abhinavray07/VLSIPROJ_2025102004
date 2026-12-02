# Part II — 2.2: CMOS carry-gating cell

The carry-gating function is `CIN_HIGH = LOW_COUT AND NOT SIMD_MODE`.
The extracted CMOS cell contains an inverter followed by a two-input AND
implementation, for eight transistors in total.

The four truth-table cases pass in `carry_gate_truth_results.csv`; the
simulation deck and console record are `carry_gate_truth.sp` and
`carry_gate_truth.log`. The report uses the physical-cell screenshot in
`screenshots/carry_gate_layout.png` and the truth-table results above.
