# MEEP input-file generator

Describe a simulation in MATLAB, check it in a drawing, and write the control file for the FDTD program MEEP.

![Output of the example](example.png)

## Background

MEEP control files are written in Scheme, where a misplaced bracket or coordinate is easy to miss. Describing objects, sources and flux planes as MATLAB structures allows loops and a picture before computing time is spent.

## Requirements

- Writing, drawing and reading files needs only MATLAB. Running the file needs MEEP with the Scheme interface (https://github.com/NanoComp/meep); it runs on Linux, macOS or Windows Subsystem for Linux.
- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

Run the example, then `meep bend.ctl | tee bend.out`; read the spectra with `read_fluxes('bend.out')`.

## Files

| File | Content |
|---|---|
| `bend.ctl` | control file |
| `example.png` | figure made by the example |
| `plot_meep.m` | Draw the xy cross-section (z = 0) of the described simulation. |
| `read_fluxes.m` | Numbers of the "flux1:, f, a, b, ..." lines of a MEEP output file. |
| `run_example.m` | example |
| `test_tool.m` | automatic checks |
| `write_meep_ctl.m` | Write a MEEP (Scheme) control file from a MATLAB description. |

## Functions: inputs and outputs

```text
plot_meep(s)
  PLOT_MEEP  Draw the xy cross-section (z = 0) of the described simulation.

d = read_fluxes(file)
  READ_FLUXES  Numbers of the "flux1:, f, a, b, ..." lines of a MEEP output file.

write_meep_ctl(file,s)
  WRITE_MEEP_CTL  Write a MEEP (Scheme) control file from a MATLAB description.
     s.cell [sx sy sz] (0 = no extent), s.resolution, s.pml, s.eps_bg
     s.objects  struct array: type 'block'|'cylinder'|'ellipsoid', eps, size (block,
                ellipsoid: [x y z]; cylinder: [radius height]), center [x y z], and an
                optional angle (deg, rotation of a block about z). Inf is allowed.
     s.sources  struct array: component 'Ez'.., fcen, df, center, size
     s.fluxes   struct array: name, fcen, df, nfreq, center, size
     s.run      struct: until (time after the sources), or decay [dT tol], component, at
```

## Checks

Balanced brackets, presence of all objects, sources and fluxes, and the output reader. MEEP was not installed on the test computer, so the generated file has not been run through MEEP itself.

## Limits

Blocks, cylinders and ellipsoids of constant permittivity; Gaussian sources.

## Origin

- Author: G. Alagappan
- Original codes: 2015-09-01 and 2015-10-28
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2015-09-01 and 2015-10-28; rewritten or packaged in December 2026.

## Please cite

No publication of the author on this topic was found. If you use this code, please cite this repository: G. Alagappan, "MEEP input-file generator", with the year and the web address of the repository.

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
