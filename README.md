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
20250603 - 20250701

### Geographic location of data collection:
Petersburg, Pennsylvania, Huntingdon County, USA, 40.644068, -77.931582 +/- 50m

### Funders and sponsors of data collection:
This study was funded by the Summer 2025 College of Ag Sciences Undergraduate Research Award, made possible through the Pennsylvania State University College of Agricultural Sciences Office of the Dean, the Office for Undergraduate Education, the Office for Research and Graduate Education, and the generous support of donors to the College of Agricultural Sciences.


Sharing/Access Information
--------------------------

### License & restrictions on data reuse:
Creative Commons Attribution 4.0 International (CC BY 4.0)

### Recommended citation for the data:
Shaffer, Lelia; Ward, Mason; Sweetman, Jon (2026). Data and Code for "Functional and taxonomic similarity of macroinvertebrate communities across plastic and leaf-litter substrates" [Data set]. Scholarsphere. https://doi.org/10.26207/0tkn-yb64

### Links to other publicly accessible locations of the data:
[(https://github.com/lks5985/macroplastic-25-26) ](https://github.com/lks5985/macroplastic-25-26)

Data & File Overview
--------------------

### File list:
`Bag weights(diff).csv`. Lists weight differences for each substrate and rebar location (calculated by subtracting final dry weight from initial weight).

`Macroplastics_Functional_Traits(CHIROPERCENTS) (1).csv`. Lists abundances of subfamilies/tribes under the family Chironomidae for each substrate.

`Macroplastics_Functional_Traits(EDITED_PA).csv`. Presence/Absence data for each substrate and rebar location.

`Macroplastics_Functional_Traits(FFGBYSUB).csv`. Lists counts of macroinvertebrates belonging to one of seven functional feeding groups for each substrate.

`Macroplastics_Functional_Traits(FT METADATA) (1).csv`. Defines a number identifier (acronym) for each functional trait state. 

`Macroplastics_Functional_Traits(TAXA METADATA) (1).csv`. Defines a four- to five-letter acronym for each taxa collected in the sample.

`Macroplastics_Functional_Traits(TRAITS_NEW).csv`. Assigns functional trait states of all measured functional traits to each taxa collected in the sample.

`Macroplastics_Physical_Data(Sheet1).csv`. Lists mean, standard deviation, minimum, and maximum values for environmental variables collected throughout the course of the study.

`Macroplastics_Taxa(TAXAABUND).csv`. Lists abundances of all taxa collected for each substrate and rebar location.

`macroplastic_diversity.R` R script for analyses of macroinvertebrate data. Calculates diversity metrics (e.g., richness, Shannon, Simpson) of macroplastic items by [rebar location / plastic type] and produces [plots / summary tables]. Contains analyses of Taxa Richness, Shannon Diversity Index, Simpson Diversity Index, Functional Rao's Quadratic Entropy, Functional Dispersion, NMDS of taxa community dissimilarity, etc.

### Additional notes:


Additional related data collected that was not included in the current data package: .csv files will be included in a GitHub repository link once it is published.
Software- or instrument-specific information needed to interpret the data, including software and hardware version numbers:
--> R version 4.6.2, packages: `vegan`, `ggplot2`, `ggsci`, `dplyr`, `stringr`, `FD`, `SYNCSA`, `dunn.test`, `tidyr`, `scales`, `patchwork`

File/Format-Specific Information
--------------------------------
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

### `Bag weights(diff).csv`
- Number of variables: 3
- Number of cases/rows: 30
- Variable list: site_id, treatment, weight_diff
- Abbreviations/info: "treatment" and "substrate" are synonymous. "Mixed" refers to a combination of all plastic types and leaf litter. weight_diff measured in grams (g)

### `Macroplastics_Functional_Traits(CHIROPERCENTS) (1).csv`
- Number of variables: 3
- Number of cases/rows: 30
- Variable list: substrate, subfam, abundance
- Abbreviations/info: "subfam" refers to taxonomic level subfamily or tribe. "Mixed" refers to a combination of all plastic types and leaf litter. Abundance measured in raw taxa counts.

### `Macroplastics_Functional_Traits(EDITED_PA).csv`
- Number of variables: 39
- Number of cases/rows: 30
- Variable list: Taxa names were abbreviated with a four- or five-letter acronym to make data visualization easier. See `Macroplastics_Physical_Data(Sheet1).csv`.

### `Macroplastics_Functional_Traits(FFGBYSUB).csv`
- Number of variables: 3
- Number of cases/rows: 42
- Variable list: substrate, feed, count
- Abbreviations/info: "feed" refers to Functional Feeding Group. Functional Feeding Groups were assigned acronyms to ensure readability and accuracy. See `Macroplastics_Functional_Traits(FT METADATA) (1).csv`. Count measured in raw taxa counts.

### `Macroplastics_Functional_Traits(TRAITS_NEW).csv`
- Number of variables: 7
- Number of cases/rows: 39
- Variable list: body size, voltinism, dispersal, respiration, ffg, diapause, locomotion
- Abbreviations/info: All functional traits were assigned acronyms to ensure readability and accuracy. See `Macroplastics_Functional_Traits(FT METADATA) (1).csv`.

### `Macroplastics_Physical_Data(Sheet1).csv`
- Number of variables: 6
- Number of cases/rows: 30
- Variable list: pH, conductivity (μS/cm), temp (°C), depth (cm), width (m), canopy cover (%)
- Abbreviations/info: SD = standard deviation, Min = minimum, Max = maximum

### `Macroplastics_Taxa(TAXAABUND).csv`
- Number of variables: 41
- Number of cases/rows: 30
- Variable list: site_id, substrate, chironomini,tanytarsini,orthocladiinae,tanypodinae,atherix,tipula,simulium,hydropsyche,cheumatopsyche,parapsyche,chimarra,plectrocnemia,neureclipsis,polycentropus,stenonema,heptagenia,cinygmula,stenacron,isonychia,procloeon,anafroptilum,labiobaetis,baetis,caenis,agnetina,acroneuria,perlinella,perlesta,leuctra,paraleuctra,nigronia,boyeria,stenogomphurus,physa,pisidium,oligochaeta,psephenus herricki,dineutus,entomobryidae
- Abbreviations/info: site_id refers to rebar number.

### `Macroplastics_Functional_Traits(FT METADATA) (1).csv`
- Number of variables: 3
- Number of cases/rows: 30
- Variable list: Functional Trait, Description, Acronym

### `Macroplastics_Physical_Data(Sheet1).csv`
- Number of variables: 2
- Number of cases/rows: 39
- Variable list: Taxa, Taxa Acronym


Methodological Information
--------------------------
 
- Description of methods used for collection/generation of data: Mesh bags contained various plastic and leaf litter treatments. Bags were attached to metal rebar embedded in the stream bank and deployed on June 3, 2025. They were left undisturbed for 28 days and were collected on July 1, 2025. Macroinvertebrates were counted and identified using a taxonomic key (Merritt et al., 2019) to the lowest possible taxonomic level, typically subfamily or genus, depending on specimen quality and the accessibility of identification. We assigned taxa functional trait designations based on Schriever and Lytle (2016). Trait states were recorded in a functional trait matrix.
- Methods for processing the data: Raw abundances were digitized into .csv files and functional trait states were transformed into presence/absence data and digitized into a .csv file. Data were cleaned in R using packages `dplyr` and `tidyr`. Diversity metrics were calculated in `macroplastic_diversity.R` using the `vegan` package.
- Environmental/experimental conditions: Environmental conditions remained relatively stable throughout the study period.
- Quality-assurance procedures: Missing data are coded as "NA".
- People involved with sample collection, processing, analysis and/or submission: 
  - Data collection: Emily Roush and Bekah Whiteman
  - Taxa identification: Ibrahim Fagbohun and Michael Skvarla
