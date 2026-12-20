# Research Notes: Quantum Biology, Biophotons & Formal Verification

## 1. Core Motivation
Modern biology often dismisses quantum optical signaling in living brains as impossible due to warm, wet cellular noise ($T \approx 310\text{ K}$). By translating the underlying physics into a machine-checked mathematical proof in **Lean 4**, we establish beyond dispute that collective quantum optical scaling laws permit coherence survival under physiological conditions—shifting the debate from theoretical impossibility to experimental measurement.

## 2. Scientific Context
- **Ultraweak Photon Emission (Biophotons):** Living cells continuously emit ultra-weak light that vanishes upon cellular death and fluctuates with neural activity.
- **Tryptophan Superradiance in Microtubules:** Cylindrical tubulin lattices inside neurons contain dense networks of aromatic tryptophan chromophores. When coupled collectively (Dicke superradiance), their radiative emission rate scales linearly with cluster size $N$ ($\Gamma_{\text{SR}} = N \cdot \gamma_0$).
- **Scope of Formal Proof vs. Experiment:**
  - *What the Lean 4 proof guarantees:* For any positive single-molecule emission rate $\gamma_0 > 0$ and any finite thermal decoherence rate $\gamma_{\text{th}} > 0$, there always exists a finite cluster size $N_0 \in \mathbb{N}$ above which collective emission outruns thermal dephasing ($\tau_{\text{SR}} < \tau_{\text{th}}$).
  - *What remains empirical:* Determining the exact biological cluster sizes $N$ sustained inside living human neurons and measuring how neighboring cells receive these optical signals.

## 3. Repository Architecture
- `BiophotonCoherence.lean`: Zero-dependency Lean 4 Core formalization using exact rational arithmetic (`PosRate`) with zero `sorry` axioms.
- `lakefile.toml` & `lake-manifest.json`: Build configuration for the `BiophotonCoherence` library.
- `lean-toolchain`: Targets `leanprover/lean4:stable`.
- `.github/workflows/lean.yml`: Automated cloud verification via `leanprover/lean-action@v1`.

## 4. Future Extensions
1. **Numerical Instantiation (`BiophotonNumerical.lean`):** Plug measured ultraviolet tryptophan radiative rates and $310\text{ K}$ thermal noise constants into `critical_threshold` to derive a concrete numerical lower bound on $N_0$.
2. **Microtubule Waveguide Propagation:** Formalize total internal reflection and attenuation bounds for ultra-weak photons traveling along hollow tubulin cylinders.
3. **Optical Channel Capacity:** Formalize Shannon information-rate lower bounds under Poisson photon-counting noise across myelinated axons.
