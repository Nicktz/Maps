# Purpose

This folder, which is backed up on github, will take you through the SAC
framework using lists and maps.

``` r
knitr::opts_chunk$set(message = FALSE)

rm(list = ls()) # Clean your environment:
gc() # garbage collection - It can be useful to call gc after a large object has been removed, as this may prompt R to return memory to the operating system.
```

    ##          used (Mb) gc trigger (Mb) max used (Mb)
    ## Ncells 484033 25.9    1039737 55.6   686428 36.7
    ## Vcells 896571  6.9    8388608 64.0  1877118 14.4

``` r
library(tidyverse)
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
BM_Monthly <- BM %>% select(date, BM_Monthly = Returns)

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

## Visualise the manager betas

``` r
g <- jitter_plotter_of_betas(Rolling_Beta, Months_back = 120, Save = F, Loc = NULL)

g
```

![](README_files/figure-markdown_github/unnamed-chunk-4-1.png)

# Music Genre plots

Note that this part will use a function that saves plots in your folder.

``` r
# Step 1: Define our lists:
genres <- fmxdat::spotify %>% filter(!is.na(genre)) %>% group_split(genre)


Result <- 
    genres %>% map_df(~genre_wrangles(., TopQtiles = 0.8, BotQtiles = 0.2))

#----------------------------------------------------
# Let's now create a plot of each category using a mapping function on a plot.
#----------------------------------------------------

cats <- Result %>% group_split(which)
# Create folder for plots in home directory:
rmsfuns::build_path("Plots")
                               
# Mapper function:
                               
# You can do the above quietly, ie without warnings using walk, not map - comes down to the same thing...
cats %>% walk(~Plotting_music_catogories(., Save = T))
# Let's now create plots per category...
# cats %>% map(~Plotting_music_catogories(.))
```
