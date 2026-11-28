# ghghaiti

The goal of ghghaiti is to provide greenhouse gas flux measurements from
compost piles of human waste in Haiti as a documented dataset. Rebecca
Ryals, Gavin McNicol, Stephen Porder and Sasha Kramer measured the
fluxes with static flux chambers at an ecological sanitation composting
site in Cap-Haïtien, Haiti, between 11 and 18 August 2016. The source
data is published on Mendeley Data under the CC BY 4.0 license
(<https://doi.org/10.17632/s6jgw63dg6.1>) and described in Ryals et
al. (2019), <https://doi.org/10.1016/j.jclepro.2019.04.079>. This
package renames the variables, writes out the coded stage of the pile
and adds the floor lining of the bin; no value of the source is changed.

## Installation

You can install the development version of ghghaiti from
[GitHub](https://github.com/) with:

``` r

# install.packages("devtools")
devtools::install_github("openwashdata/ghghaiti")
```

``` r

## Run the following code in console if you don't have the packages
## install.packages(c("dplyr", "knitr", "readr", "stringr", "gt", "kableExtra"))
library(dplyr)
library(knitr)
library(readr)
library(stringr)
library(gt)
library(kableExtra)
```

Alternatively, you can download the individual datasets as a CSV or XLSX
file from the table below.

1.  Click Download CSV. A window opens that displays the CSV in your
    browser.
2.  Right-click anywhere inside the window and select “Save Page As…”.
3.  Save the file in a folder of your choice.

| dataset | CSV | XLSX |
|:---|:---|:---|
| ghghaiti | [Download CSV](https://github.com/openwashdata/ghghaiti/raw/main/inst/extdata/ghghaiti.csv) | [Download XLSX](https://github.com/openwashdata/ghghaiti/raw/main/inst/extdata/ghghaiti.xlsx) |

## Data

The package provides access to one dataset with fluxes of carbon
dioxide, methane and nitrous oxide from compost piles of human waste.

``` r

library(ghghaiti)
```

### ghghaiti

The dataset `ghghaiti` contains data about 40 flux measurements on a
compost pile in a bin with a cement floor and a compost pile in a bin
with a soil floor, the second one before and after its first turning. It
has 40 observations and 15 variables

``` r

ghghaiti |> 
  head(3) |> 
  gt::gt() |>
  gt::as_raw_html()
```

| date | pile_type | bin_number | lining | pile_number | position | replicate | edges | co2_flux | ch4_flux | n2o_flux | position_length | position_width | temp_6in | temp_18in |
|---:|:---|---:|:---|---:|:---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2016-08-16 | turned | 16 | unlined | 111 | L | 1 | 2 | 92 | 0 | 294 | 121.9 | 25.4 | 59 | 58 |
| 2016-08-16 | turned | 16 | unlined | 111 | L | 2 | 1 | 128 | 0 | 243 | 254.0 | 22.9 | 62 | 58 |
| 2016-08-16 | turned | 16 | unlined | 111 | L | 3 | 1 | 146 | 0 | 336 | 393.7 | 25.4 | 62 | 58 |

For an overview of the variable names, see the following table.

| variable_name | variable_type | description |
|:---|:---|:---|
| date | Date | Date the sample was collected. |
| pile_type | character | Stage of the compost pile at the time of measurement: “static” before the first turning or “turned” after it. |
| bin_number | integer | Number of the compost bin the pile was built in. |
| lining | character | Floor of the bin the pile was built in: “lined” for a cement floor with a blocked overflow pipe, “unlined” for a soil floor. |
| pile_number | integer | Number of the compost pile. |
| position | character | Position within the pile: A to D on a grid of four by three for static piles, H (high) or L (low) for turned piles. |
| replicate | integer | Number of the replicate for that position. |
| edges | integer | Number of pile edges at the measurement position: 0 for the centre of the pile, 1 for an edge and 2 for a corner. |
| co2_flux | numeric | Flux of carbon dioxide in µmol per square metre per second. |
| ch4_flux | numeric | Flux of methane in µmol per square metre per second. |
| n2o_flux | numeric | Flux of nitrous oxide in nmol per square metre per second. |
| position_length | numeric | Position along the length of the pile. |
| position_width | numeric | Position along the width of the pile. |
| temp_6in | numeric | Pile temperature 6 inches from the surface. |
| temp_18in | numeric | Pile temperature 18 inches from the surface. |

## Example

The plot below shows the methane fluxes measured on the two static
piles, one in a bin with a cement floor (lined) and one in a bin with a
soil floor (unlined). It is a first look at the comparison the
experiment was set up for.

``` r

library(ghghaiti)
# install.packages("ggplot2")
library(ggplot2)

ghghaiti |>
  dplyr::filter(pile_type == "static") |>
  ggplot(aes(x = lining, y = ch4_flux)) +
  geom_boxplot(outlier.shape = NA) +
  geom_jitter(width = 0.1, alpha = 0.6) +
  labs(x = "Floor of the compost bin",
       y = "Methane flux (µmol per square metre per second)",
       title = "Methane fluxes from static compost piles by floor lining")
```

![](reference/figures/README-unnamed-chunk-7-1.png)

## License

Data are available as
[CC-BY](https://github.com/openwashdata/ghghaiti/blob/main/LICENSE.md).

## Citation

Published by openwashdata, <https://openwashdata.org>.

The full citation with BibTeX and the authors with their ORCID iDs are
on the [authors
page](https://openwashdata.github.io/ghghaiti/authors.html), and
[CITATION.cff](https://github.com/openwashdata/ghghaiti/blob/main/CITATION.cff)
holds the same in machine readable form.

The data were first published in
<https://doi.org/10.1016/j.jclepro.2019.04.079>. Please cite that source
as well.

Please cite this package using:

``` r

citation("ghghaiti")
#> If you use this dataset, please cite both the data package and the
#> original article listed under references.
#> 
#>   Ryals R, McNicol G, Porder S, Kramer S, Schöbitz L (2026). "ghghaiti:
#>   Greenhouse Gas Fluxes from Compost Piles of Human Waste in Haiti."
#>   <https://openwashdata.github.io/ghghaiti/>.
#> 
#>   Ryals R, McNicol G, Porder S, Kramer S (2019). "Greenhouse gas fluxes
#>   from human waste management pathways in Haiti." _Journal of Cleaner
#>   Production_, *226*(2019), 106-113. doi:10.1016/j.jclepro.2019.04.079
#>   <https://doi.org/10.1016/j.jclepro.2019.04.079>.
#> 
#> To see these entries in BibTeX format, use 'print(<citation>,
#> bibtex=TRUE)', 'toBibtex(.)', or set
#> 'options(citation.bibtex.max=999)'.
```
