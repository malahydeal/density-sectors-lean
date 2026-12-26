import Lake
open Lake DSL

package «density-sectors-lean» where

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.35.0-rc2"

require «LeanDiracDerivation» from git
  "https://github.com/gpartin/LeanDiracDerivation.git" @ "34502e7041091572052b1dd19b264bc129746d79"

@[default_target]
lean_lib DensitySectors

lean_lib Audit
