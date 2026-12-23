## Release summary

This is a small release. shiny, miniUI and rstudioapi move from Imports
to Suggests, since only the RStudio addin (read_ascii_setup_addin()) uses
them, so installing asciiSetupReader no longer installs shiny. The addin
checks that they are installed with requireNamespace() and, if one is
missing, stops with a message that gives the install.packages() line.
Reading files is unchanged.

## Test environments

* local Windows 11 install, R 4.6.1, with and without shiny, miniUI and
  rstudioapi installed
* win-builder (R-devel)
* GitHub Actions: macOS (R release), Windows (R release), Ubuntu (R devel,
  release and oldrel-1)

## R CMD check results

0 errors | 0 warnings | 1 note

* Found the following files/directories: 'lastMiKTeXException'

  This note is from the local Windows machine only: MiKTeX left this file
  in the temp directory while building the PDF manual. It isn't written
  by the package, and the GitHub Actions checks had no notes.

## Reverse dependencies

There is 1 reverse dependency (psidread). R CMD check of psidread 1.0.7
with this version of asciiSetupReader returns Status: OK.
