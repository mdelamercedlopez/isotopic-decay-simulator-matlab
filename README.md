# Isotopic Decay & Shielding Design Simulator (MATLAB)

A MATLAB computational tool that models radioactive decay curves for nuclear isotopes and provides preliminary containment vessel shielding recommendations based on the dominant radiation emission type.

## Key Features
* **Expanded External Database (`isotopes.csv`):** Automatically imports physical properties (molar mass, half-life, and primary emission type) for 40+ key fission products, activation products, actinides, and industrial/medical radioisotopes using standard chemical symbols (e.g., `Cs-137`, `Co-60`, `Pu-239`).
* **Interactive Input Validation:** Prompts the user for an isotope symbol and loops seamlessly if an invalid entry is provided, displaying the full list of available isotopes without terminating the script.
* **Radioactive Decay Modeling:** Computes the initial number of nuclei ($N_0$) from a user-defined mass and simulates exponential decay $N(t) = N_0 e^{-\lambda t}$ over a custom time horizon.
* **Automated Visualization:** Generates clean, labeled decay curves showing remaining nuclei over time.
* **Preliminary Shielding & Containment Design:** Recommends shielding materials, thicknesses, and technical justifications based on the detected emission type:
  * **Alpha:** Low-density polymers (PMMA / standard plastic).
  * **Beta:** Low-Z materials (aluminum / thick plexiglass) to minimize Bremsstrahlung radiation.
  * **Beta (Bremsstrahlung) & Gamma:** Dual-layer or high-Z shielding (Lead / High-Density Stainless Steel), estimating the required thickness via the **Beer–Lambert attenuation law** to reduce gamma dose to 1%.

## Repository Contents
* `isotopic_decay_simulator.m` — Main MATLAB script.
* `isotopes.csv` — Reference database containing isotope symbols, molar masses ($\text{g/mol}$), half-lives (years), and primary emission types.

## How to Run
1. Download `isotopic_decay_simulator.m` and `isotopes.csv` into the same MATLAB working directory.
2. Run the script in MATLAB.
3. Follow the command-window prompts to enter:
   * Isotope symbol (e.g., `Cs-137`, `Co-60`, `Sr-90`)
   * Released mass (g)
   * Maximum simulation time (years)

## Sample Output
<img width="1638" height="837" alt="Cs137_decay_curve" src="https://github.com/user-attachments/assets/68306b26-1679-407d-bcd3-2829e356e84f" />
<img width="709" height="160" alt="Cs137_console_output" src="https://github.com/user-attachments/assets/b8cd2aa1-1858-46a1-9483-7ef9aebb5b65" />
<img width="1615" height="837" alt="Co60_decay_curve" src="https://github.com/user-attachments/assets/dd64d30a-6b40-450f-8e21-ed763fbf60cc" />
<img width="709" height="156" alt="Co60_console_output" src="https://github.com/user-attachments/assets/8b6ac28d-f7ba-4dd0-a089-04c7817962b8" />
