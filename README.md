# Purpose

This folder, which is backed up on github, will take you through the SAC
framework using lists and maps.

``` r
rm(list = ls()) # Clean your environment:
gc() # garbage collection - It can be useful to call gc after a large object has been removed, as this may prompt R to return memory to the operating system.
```

    ##          used (Mb) gc trigger (Mb) max used (Mb)
    ## Ncells 483952 25.9    1039505 55.6   686428 36.7
    ## Vcells 896051  6.9    8388608 64.0  1877118 14.4

``` r
library(tidyverse)
```

    ## ── Attaching core tidyverse packages ──────────────────────── tidyverse 2.0.0 ──
    ## ✔ dplyr     1.1.4     ✔ readr     2.1.5
    ## ✔ forcats   1.0.0     ✔ stringr   1.5.1
    ## ✔ ggplot2   3.5.1     ✔ tibble    3.2.1
    ## ✔ lubridate 1.9.3     ✔ tidyr     1.3.1
    ## ✔ purrr     1.0.2     
    ## ── Conflicts ────────────────────────────────────────── tidyverse_conflicts() ──
    ## ✖ dplyr::filter() masks stats::filter()
    ## ✖ dplyr::lag()    masks stats::lag()
    ## ℹ Use the conflicted package (<http://conflicted.r-lib.org/>) to force all conflicts to become errors

``` r
list.files('code/', full.names = T, recursive = T) %>% .[grepl('.R', .)] %>% as.list() %>% walk(~source(.))

library(fmxdat)
```

# In this step, I want to load my data into R.

The data looks at fund manager returns, that I want to run a regression
on.

I’ve been tasked to ….

-   Add your own detail and understanding of the question

``` r
# Data:
active_mans <- fmxdat::ASISA
BM <- fmxdat::Local_Indexes %>% filter(Tickers %in% "J433")

# Split manager returns into its own list:

Manager_list <- active_mans %>% group_split(FundName)
# E.g., now see:
# Manager_list[[1]]
# Manager Count:
length(Manager_list)
```

    ## [1] 252

## Rolling Regression function

Here we create a function that does a rolling 36 month regression for
each manager onto the benchmark.

This is a map within a map.

``` r
#----------------------------------------------------
# Note this will take some time to run...
#----------------------------------------------------

Rolling_Beta <- 
    Manager_list[1:20] %>% map_df(~Roll_regression_map(., BM_Monthly, Nsel = 36, Silent = F))
```

``` r
g <- jitter_plotter_of_betas(Rolling_Beta, Months_back = 120, Save = F, Loc = NULL)

g
```
