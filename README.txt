Moiré magnons: note, LaTeX and Mathematica reproduction

Contents
- main.pdf: compiled research note.
- main.tex (including the complete body), Style.sty, References.bib and fig/: LaTeX sources and figures.
- mathematica/main.nb: integrated reproduction notebook with all code embedded.
- mathematica/figure_1_21.nb: single-layer and moiré Hamiltonians, spin Nernst calculations,
  import of the saved Berry-curvature cache, and plotting.
- mathematica/BCtotallarge01_eta0.07spinnearesteffectnewnew3.mx: saved moiré Berry data.
- mathematica/output/: corrected figures referenced by the note.

Downloading the large data file
The .mx file is tracked with Git LFS. Install Git LFS before cloning, then run:
  git lfs install
  git clone <repository URL>
  cd <repository directory>
  git lfs pull
The actual .mx file is approximately 481 MiB. A small text pointer alone is not the data.

Mathematica
Tested with Wolfram 14.2 on Windows.
Open mathematica/main.nb; evaluate Setup, then the desired figure sections.
All code and plotting data for this notebook are embedded; external .wl files are not required.

Open mathematica/figure_1_21.nb for the spin Nernst calculation.
The Berry cache is read from the same directory as this notebook.
The saved array has dimensions 22500 x 676 x 2: k points x bands x {energy, Berry curvature}.
runMoire=False disables the expensive Berry-curvature recomputation.
useCachedBerry=True reads the existing .mx data and performs the thermal sum instead.
The single-layer calculation is enabled by runIsolated=True.
If the cache is unavailable, the plot explicitly labels its fallback to the saved curve.
No moiré Berry-curvature recomputation was performed while preparing this repository.

LaTeX
Run build.ps1 in PowerShell, or:
  pdflatex -interaction=nonstopmode -halt-on-error main.tex
  biber main
  pdflatex -interaction=nonstopmode -halt-on-error main.tex
  pdflatex -interaction=nonstopmode -halt-on-error main.tex

Data conventions
The original Mathematica fitting inputs are authoritative; the earlier Excel dataset is not used.
The original fitting s=1.7 and magnon-model S=3/2 conventions are retained.
M3-M4 at AB stacking is +11.1 meV in the z direction.
The note's two density panels use the same unweighted k-point sum.
upload_manifest.json records SHA-256 hashes of the selected source artifacts.
