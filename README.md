# Isotopic Decay & Shielding Design Simulator (MATLAB)

A MATLAB computational tool that models radioactive decay curves for specific isotopes and provides preliminary containment vessel shielding recommendations based on the dominant radiation emission type.

## Key Features
* **Automated Database Integration:** Imports physical properties (molar mass, half-life, and primary emission type) from an external CSV database (`isotopos.csv`).
* **Radioactive Decay Modeling:** Calculates the initial number of nuclei ($N_0$) from a user-defined mass and simulates the exponential decay $N(t) = N_0 e^{-\lambda t}$ over a custom time horizon.
* **Automated Visualization:** Generates clean, labeled decay plots showing remaining nuclei over time.
* **Preliminary Shielding & Containment Design:** Recommends shielding materials and thicknesses based on the detected emission type:
  * **Alpha:** Low-density polymers (PMMA / plastic).
  * **Beta:** Low-Z materials (aluminum / thick plexiglass) to minimize Bremsstrahlung radiation.
  * **Beta (Bremsstrahlung) & Gamma:** Dual-layer or high-Z shielding (Lead / Stainless Steel), estimating the required thickness using the **Beer–Lambert attenuation law** to reduce gamma dose to 1%.

## How to Run
1. Download the `.m` script and the `isotopos.csv` database file into the same MATLAB working directory.
2. Run the script in MATLAB.
3. Follow the command-window prompts to enter:
   * Isotope name (e.g., `Cs-137`, `Co-60`)
   * Released mass (g)
   * Maximum simulation time (years)
