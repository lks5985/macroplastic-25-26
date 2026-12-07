*This README.md file was generated on 20261207 by Lelia Shaffer*

General Information
------------------

### Title:

*Data and Code for "Functional and taxonomic similarity of macroinvertebrate communities across plastic and leaf-litter substrates"*

### Author Information:

- Principal Investigator: Lelia S. Shaffer, lks5985@psu.edu
- Associate or Co-investigator: Mason S. Ward, Jon N. Sweetman
- Alternate Contact(s): msw5688@psu.edu, jfs6745@psu.edu

### Date of data collection/creation:
<!-- 20250603 - 20250701 -->

### Geographic location of data collection:
<!-- Petersburg, Pennsylvania, Huntingdon County, USA, 40.644068, -77.931582 +/- 50m --> 

### Funders and sponsors of data collection:
This study was funded by the Summer 2025 College of Ag Sciences Undergraduate Research Award, made possible through the Pennsylvania State University College of Agricultural Sciences Office of the Dean, the Office for Undergraduate Education, the Office for Research and Graduate Education, and the generous support of donors to the College of Agricultural Sciences.


Sharing/Access Information
--------------------------

### License & restrictions on data reuse:
<!-- Creative Commons Attribution 4.0 International (CC BY 4.0)  -->

### Recommended citation for the data:
<!-- This dataset is not yet published. Please contact Lelia Shaffer, lks5985@psu.edu
before using it. A formal citation will be added once it is released. -->


Data & File Overview
--------------------

### File list:
<!-- R script for analyses of macroinvertebrate data. Calculates diversity metrics (e.g., richness, Shannon, Simpson) of macroplastic items by [rebar location / plastic type] and produces [plots / summary tables]. Contains analyses of Taxa Richness, Shannon Diversity Index, Simpson Diversity Index, Functional Rao's Quadratic Entropy, Functional Dispersion, NMDS of taxa community dissimilarity, etc. -->

### Additional notes:

<!-- 
Additional related data collected that was not included in the current data package: .csv files will be included in a GitHub repository link once it is published.
Software- or instrument-specific information needed to interpret the data, including software and hardware version numbers:
--> R version 4.x, packages: `vegan`, `ggplot2`, `ggsci`, `dplyr`, `stringr`, `FD`, `SYNCSA`, `dunn.test`, `tidyr`, `scales`, `patchwork`

File/Format-Specific Information
--------------------------------
<!--Create sections for each datafile or set, as appropriate-->

### `macroplastic_diversity.R`
- Code Usage:
  - Open the script in R or RStudio and set the working directory to the project folder:
    ```r
    setwd("path/to/project")
    ```
  - Install the required packages (first time only):
    ```r
    install.packages(c("vegan", "ggplot2", "ggsci", "dplyr", "stringr", "FD", "SYNCSA", "dunn.test", "tidyr", "scales", "patchwork"))
    ```
  - Run the whole script:
    ```r
    source("macroplastic_diversity.R")
    ```
  - Results are saved to the `output/` folder.

Methodological Information
--------------------------

<!-- 
Description of methods used for collection/generation of data: Mesh bags contained various plastic and leaf litter treatments. Bags were attached to metal rebar embedded in the stream bank and deployed on June 3, 2025. They were left undisturbed for 28 days and were collected on July 1, 2025. Macroinvertebrates were counted and identified using a taxonomic key (Merritt et al., 2019) to the lowest possible taxonomic level, typically subfamily or genus, depending on specimen quality and the accessibility of identification. We assigned taxa functional trait designations based on Schriever and Lytle (2016). Trait states were recorded in a functional trait matrix.
Methods for processing the data: Raw abundances were digitized into .csv files and functional trait states were transformed into presence/absence data and digitized into a .csv file. Data were cleaned in R using packages `dplyr` and `tidyr`. Diversity metrics were calculated in `macroplastic_diversity.R` using the `vegan` package. Final files: `[filename].csv`, 
Environmental/experimental conditions: Environmental conditions remained relatively stable throughout the study period.
Describe any quality-assurance procedures performed on the data: Missing data are coded as "NA".
People involved with sample collection, processing, analysis and/or submission: 
--> Data collection: Emily Roush and Bekah Whiteman 
    Taxa identification: Ibrahim Fagbohun and Michael Skvarla   --!>
