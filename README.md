
<!-- README.md is generated from README.Rmd. Please edit that file -->

autoplotter <!-- badges: start --> <!-- badges: end -->

autoplotter is a lightweight R package designed to simplify exploratory
data analysis (EDA). It provides helper functions to:

load data from common file formats

detect column types

automatically generate appropriate plots

summarize datasets

The goal is to make EDA faster, cleaner, and more intuitive.

Installation You can install the development version of autoplotter from
GitHub with:

``` r
# install.packages("devtools")
devtools::install_github("YOUR_GITHUB_USERNAME/autoplotter")
```

Replace YOUR_GITHUB_USERNAME with your actual GitHub username.

Usage Load data load_data() automatically detects the file type (CSV,
Excel, RDS) and loads it accordingly.

``` r
library(autoplotter)

df <- load_data("data/example.csv")
```

Detect column types detect_types() classifies each column as numeric,
categorical, or other.

``` r
detect_types(df)
```

Automatically generate plots auto_plot() chooses the appropriate plot
based on the column types:

numeric → histogram

categorical → bar plot

numeric + numeric → scatterplot

categorical + numeric → boxplot

``` r
auto_plot(df, "age")
auto_plot(df, "age", "bmi")
```

Summarize a dataset summarize_data() gives a quick overview of each
column:

type

number of missing values

number of unique values

min/mean/max for numeric columns

``` r
summarize_data(df)
```

Below is a fully reproducible example using the built-in mtcars dataset:

``` r
library(autoplotter)

df <- mtcars

detect_types(df)
#> # A tibble: 11 × 2
#>    column type   
#>    <chr>  <chr>  
#>  1 mpg    numeric
#>  2 cyl    numeric
#>  3 disp   numeric
#>  4 hp     numeric
#>  5 drat   numeric
#>  6 wt     numeric
#>  7 qsec   numeric
#>  8 vs     numeric
#>  9 am     numeric
#> 10 gear   numeric
#> 11 carb   numeric

auto_plot(df, "mpg", "hp")
```

<img src="man/figures/README-unnamed-chunk-7-1.png" alt="" width="100%" />

``` r

summarize_data(df)
#> # A tibble: 11 × 7
#>    column type    missing unique_values    mean   min    max
#>    <chr>  <chr>     <int>         <int>   <dbl> <dbl>  <dbl>
#>  1 mpg    numeric       0            25  20.1   10.4   33.9 
#>  2 cyl    numeric       0             3   6.19   4      8   
#>  3 disp   numeric       0            27 231.    71.1  472   
#>  4 hp     numeric       0            22 147.    52    335   
#>  5 drat   numeric       0            22   3.60   2.76   4.93
#>  6 wt     numeric       0            29   3.22   1.51   5.42
#>  7 qsec   numeric       0            30  17.8   14.5   22.9 
#>  8 vs     numeric       0             2   0.438  0      1   
#>  9 am     numeric       0             2   0.406  0      1   
#> 10 gear   numeric       0             3   3.69   3      5   
#> 11 carb   numeric       0             6   2.81   1      8
```
