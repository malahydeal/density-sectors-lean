# Density Sectors (Lean 4)

Density-dependent sector masses on Greg Partin's lattice.

Joe Bolle. Built on [gpartin/LeanDiracDerivation](https://github.com/gpartin/LeanDiracDerivation)
at commit `34502e7041091572052b1dd19b264bc129746d79`, Lean / Mathlib `v4.35.0-rc2`.

## What this is

Greg proved the free Dirac equation comes out of his lattice with one
mass shared by both sectors. This file gives each sector its own mass,
set by a density variable `x = rho / rho_lab`:

- Sector A (heavy): `rA(x) = 0.511 * x` MeV. At lab density `x = 1`, the electron mass.
- Sector B (light, not massless): `rB(x) = 1e-7 * (1 + 0.05 * x)` MeV.

## What it proves

1. Both sector masses are positive / nonzero in their density ranges.
2. `rA(1) = 0.511` MeV.
3. Each sector modal square is Greg's modal square with the mass
   replaced by the sector mass, and splits as
   `omega^2 = r(x)^2 + 12*|p|^2 + C19 remainder`.
   The density coupling touches only the mass term. The remainder
   and its bound are unchanged.
4. The sector-switch weight is exactly `1/2` at the critical density ratio.
5. The free Dirac equation holds for each sector with its own density
   mass, by direct application of Greg's intertwining theorem, which
   is already parametric in the mass.

## Claim limits (read this)

- The mass forms `rA`, `rB`, the critical density, and the switch
  steepness are **chosen inputs, not derived** from the lattice.
- This does **not** prove dark matter, a superfluid universe, or any
  measured physics. It proves: in this model, density-set sector
  masses slot into Greg's lattice Dirac derivation with only the mass
  term changed, and the sector equations follow.
- Candidate only. Stress-test it, tell me where it breaks.

## Build

```sh
lake exe cache get
lake build DensitySectors
lake build Audit
```

`Audit.lean` prints the axioms behind each headline theorem.
Verified 2026-12-25: clean build, no `sorry`, no warnings in
`DensitySectors.lean` / `Audit.lean`, axioms only the standard three
(`propext`, `Classical.choice`, `Quot.sound`). Warnings in the build
log come from upstream dependency files, not this repo.

## License

MIT. Upstream LeanDiracDerivation is MIT, copyright G. D. Partin.
