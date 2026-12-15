# Overview

This is an
[open-science project](http://en.wikipedia.org/wiki/Open_notebook_science)
by the
[Phyletica Lab](http://phyletica.org)
to test hypotheses about box turtle species limits using phylogenetic
methods.

# Setting up the project's environment

To initialize the project's pixi workspace and install other software
dependencies, run the `setup_project_env.sh` script:

    bash setup_project_env.sh

# Test analyses with Gecko data

Before analyzing the *Terrapene* data, we wanted to verify that we had BEAST2
and the SPEEDEMON package working correctly.
To do this, we re-analyzed the *Hemidactylus* gecko data of
[Leaché et al. (2014)](https://doi.org/10.1093/sysbio/syu018)
that was analyzed by
[Douglas and Bouckaert (2022)](https://doi.org/10.1038/s42003-022-03723-z)
in their paper that introduced the SPEEDEMON method.

## Getting the gecko data

You can find the gecko data in the file `data/hemi.nex`.
These data were downloaded and converted to nexus format using the
`scripts/get_example_data.sh` Bash script.

## Setting up BEAST XML file

We used `bin/beauti` to setup the XML file for the BEAST2 SPEEDEMON analysis.
We used the snapper template and the `data/hemi.nex` alignment and tried to
specify settings as similar to 
[Douglas and Bouckaert (2022)](https://doi.org/10.1038/s42003-022-03723-z)
as possible.
We saved the XML file from beauti as `data/hemi.xml`.

## Setting up an alternative BEAST XML file

A couple of settings used in the original paper seemed a bit odd, so we also
set up an XML file with these settings adjusted.
The changes from the settings used in the XML file setup to match the paper:

-   We changed the "nonpolymorphic" from true to false; there are no
    nonpolymorphic sites in the data
-   We changed the parameterization of the gamma prior on coalescent rate from
    shape-scale to shape-rate.
    The parameter values are shape=100.0 and other=0.01. Parameterized as shape
    and scale, this prior has a mean of 1.0, which means the mutation-scaled
    mean effective population size is 1.0.
    However, the mutation-scaled effective population size for geckos is likely
    in the neighborhood of 0.0001.
    Changing the parameterization to shape and rate makes the mean of the gamma
    prior on the coalescent rate 10,000, which makes the mean mutation-scaled
    effective population size 1/10,000 = 0.0001.

We saved this revised XML file as `data/hemi-rev.xml`.

# Box turtle analyses

Our goal was to test the species delimitation hypotheses proposed by
[Martin et al. (2021)](https://doi.org/10.1111/1755-0998.13350)
by reanalyzing their data using SPEEDEMON.

## Getting the box turtle data

We downloaded the
[Dryad archive](https://doi.org/10.5061/dryad.xgxd254fc)
associated with the Martin et al. (2021) paper.
The file `data/run1-from-dryad-martin-et-al-2021.xml` is
a copy of the following file from archive downloaded from Dryad:

-   `box_mecr_uml/speciesDelim/BFD/inputFiles/xmlFiles/run1.xml`

We used the `scripts/convert_terrapene_data.sh` script to convert the SNP data
in the 
`data/run1-from-dryad-martin-et-al-2021.xml`
into nexus format.
The nexus file created by the `convert_terrapene_data.sh` script is located at
`data/terrapene.nex`.
This is the file we imported into beauti to create the XML file for the
SPEEDEMON analyses.

## Setting up BEAST XML file

We used `bin/beauti` to setup the XML file for the BEAST2 SPEEDEMON analysis.
We used the snapper template and the `data/terrapene.nex` alignment. 
We use the settings from
[Douglas and Bouckaert (2022)](https://doi.org/10.1038/s42003-022-03723-z)
as a guide and tried to choose reasonable settings for the priors.
We saved the XML file from beauti as `data/terrapene-epsilon-0001.xml`.
Please see this file for the full configuration of the SPEEDEMON analyses.

# License

This work is marked <a href="https://creativecommons.org/publicdomain/zero/1.0/">CC0 1.0</a><img src="https://mirrors.creativecommons.org/presskit/icons/cc.svg" alt="" style="max-width: 1em;max-height:1em;margin-left: .2em;"><img src="https://mirrors.creativecommons.org/presskit/icons/zero.svg" alt="" style="max-width: 1em;max-height:1em;margin-left: .2em;">
