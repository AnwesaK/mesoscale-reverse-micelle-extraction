[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25472638.svg)](https://doi.org/10.5281/zenodo.25472638)

# Combined Supramolecular and Mesoscale Modelling of Liquid–Liquid Extraction of Rare Earth Salts

Fortran solvers and Gnuplot visualization scripts for modelling weak reverse-micellar self-assembly and liquid–liquid extraction of lanthanide salts ($\mathrm{Eu(NO_3)_3}$) by malonamide extractants (DMDOHEMA in heptane) in the Winsor II regime.

## Accompanying Publication
If you use this codebase or plotting scripts, please cite:
> **A. Karmakar**, M. Duvail, M. Bley, T. Zemb, J.-F. Dufrêche, *"Combined supramolecular and mesoscale modelling of liquid–liquid extraction of rare earth salts"*, **Colloids and Surfaces A: Physicochemical and Engineering Aspects**, **2018**, *555*, 713–727. DOI: [10.1016/j.colsurfa.2018.07.013](https://doi.org/10.1016/j.colsurfa.2018.07.013)

## Repository Structure & Figure Mapping

### Input Files (Root Directory)
* `ext_salt.dat` — Aqueous $\mathrm{Eu(NO_3)_3}$ molality input ($0.01\text{ mol kg}^{-1}$).
* `ctot.dat` — Extractant concentration / species reference table required by the mass-action solvers.

### Fortran Solvers (`src/`)
| File | Key Physics & Parameters | Paper Equation(s) | Paper Figure(s) |
| :--- | :--- | :--- | :--- |
| `src/fig04_08_free_energy_maps_0.5m.f` | $1000 \times 1000$ $(N_{\mathrm{water}}, N_{\mathrm{electrolyte}})$ grid at $m_{\mathrm{ext}} = 0.5\text{ mol kg}^{-1}$, $N_{\mathrm{lig}} = 4$ | Eqs. (14)–(39) | **Figs. 4(a), 8(a)** (`fort.40`, `fort.65`) |
| `src/fig03_08_free_energy_maps_3m.f` | $1000 \times 1000$ $(N_{\mathrm{water}}, N_{\mathrm{electrolyte}})$ grid at $m_{\mathrm{ext}} = 3.0\text{ mol kg}^{-1}$, $N_{\mathrm{lig}} = 4$ | Eqs. (14)–(39) | **Figs. 3, 4(b), 6, 7, 8(b)** (`fort.20`, `fort.40`, `fort.45`, `fort.65`) |
| `src/fig04_08_free_energy_maps_10m.f` | $1000 \times 1000$ $(N_{\mathrm{water}}, N_{\mathrm{electrolyte}})$ grid at $m_{\mathrm{ext}} = 10.0\text{ mol kg}^{-1}$, $N_{\mathrm{lig}} = 4$ | Eqs. (14)–(39) | **Figs. 4(c), 8(c)** (`fort.40`, `fort.65`) |
| `src/fig05_real_ideal_activity.f` | Gibbs–Duhem electrolyte interaction parameter $I(s)$ and derivative $dI(s)/ds$ up to $55.55\text{ mol kg}^{-1}$ | Eqs. (4), (65), (68) | **Fig. 5(a)–(b)** ($m_{\mathrm{limit}} = 18.6\text{ mol kg}^{-1}$, `fort.22`, `fort.23`) |
| `src/fig09_cmc_water_coextraction.f` | Extractant concentration scan ($C_{\mathrm{extract.}} \in [0.01, 1.00]\text{ mol L}^{-1}$) at $\kappa^* = 2.5\text{ }k_B T$, $\Delta G_0 = +56.93\text{ }k_B T$ | Eq. (46) | **Fig. 9(a)–(b)** (`ctot.dat`, `fort.74`–`fort.76`) |
| `src/fig10_11_13_extractant_scan.f` | Extractant concentration scan ($C_{\mathrm{extract.}} \in [0.01, 1.00]\text{ mol L}^{-1}$) at favorable complexation $\Delta G_0 = -56.93\text{ }k_B T$ | Eqs. (38), (46)–(47) | **Figs. 10(a)–(c), 11(a)–(f), 13(a)–(b)** (`fort.74`–`fort.80`) |
| `src/fig10_12_complexation_full_3m.f` | Master $\Delta G_0 \in [-80, +20]\text{ }k_B T$ scan at $C_L^{\mathrm{tot}} = 1.0\text{ mol L}^{-1}$, $\kappa^* = 10\text{ }k_B T$, $m_{\mathrm{supp}} = 3.0\text{ mol kg}^{-1}$ *(toggle terms in `Gmic` and `msup` for individual decomposition curves)* | Eqs. (38), (46)–(47) | **Fig. 10(d)–(f)** & **Fig. 12** (`fort.77`, `fort.79`) |
| `src/figSI4_SI5_complexation_mu0L.f` | $\Delta G_0 \in [-80, +20]\text{ }k_B T$ scan including explicit free-ligand standard potential $+n_L \mu_L^0$ ($\mu_L^0 = 1.12\text{ }k_B T$) | Eqs. (38), (46)–(47) | **Figs. SI-4 & SI-5** (`fort.74`–`fort.75`, `fort.79`–`fort.80`) |

### Gnuplot Scripts (`gnuscript/`)
* `gnuscript/plot_fig03_chain_energy_maps.gnu` — Generates the $3 \times 2$ multiplot heatmap (`chain_new4.eps`) of chain bending free energy $\mu_{\mathrm{chain}}$ across $(p_0, \kappa^*)$ (**Figure 3**).
* `gnuscript/plot_fig08_total_energy_salt.gnu` — Generates the 3-panel `pm3d` heatmap (`tot_ener_low.eps`) of total micelle free energy across external salt molalities $m_{\mathrm{ext}} = 0.5, 3, 10\text{ mol kg}^{-1}$ (**Figure 8**).
* `gnuscript/plot_figSI_total_energy_rigidity.gnu` — Generates the extended $3 \times 2$ multiplot `pm3d` heatmap (`tot_ener_comb.eps`) comparing low ($\kappa^* = 2.5\text{ }k_B T$, panels a–c) and high ($\kappa^* = 15\text{ }k_B T$, panels d–f) chain rigidity across external salt molalities.

## Compilation & Usage
Run from the root directory (where `ext_salt.dat` and `ctot.dat` are located) using `gfortran`:

    gfortran -O3 src/fig10_11_13_extractant_scan.f -o run_extraction
    ./run_extraction

To generate the PostScript figures from the resulting data matrices:

    gnuplot gnuscript/plot_fig03_chain_energy_maps.gnu
    gnuplot gnuscript/plot_fig08_total_energy_salt.gnu

## Acknowledgments
This work was carried out at the Institut de Chimie Séparative de Marcoule (ICSM, UMR 5257, CEA, CNRS, Université de Montpellier, ENSCM) and supported by the European Research Council (ERC) under the European Union's Seventh Framework Programme (FP/2007–2013) / ERC Grant Agreement No. **320915** (*REE-CYCLE: Rare Earth Element reCYCling with Low harmful Emissions*).

## License
Released under the **MIT License** — see the `LICENSE` file for details.
