# We had our first list: the managers:  Manager_list

# ...and then within the function I want to map across the relevant dates for that manager.

# So its a map within a map!

Roll_regression_map <- function(Manager_list, BM_Monthly, Nsel = 36, Silent = F){

    # Again, for stepping through the function this is useful:
    # Manager <- Manager_list[[2]]
    Manager <- Manager_list

    # THIS IS AN IMPORTANT STEP:::: using NULL
    if( nrow(Manager) < Nsel ) return(NULL)

    if(!Silent) message(glue::glue("Starting: {unique(Manager$FundName)}"))

    # Identify the rolling dates:
    Alldates <- Manager %>% select(date) %>% unique %>% arrange(date)

    # Let's do Rolling 36 month returns:

    Roll_Dates <- Alldates %>% pull(date) %>% fmxdat::Date_Roller(., N = Nsel)

    # Now create a function to map across all dates for this manager:
    dfreg <-
        left_join(Manager, BM_Monthly %>% select(date, BM_Monthly) %>% unique, by = "date")

    Map_roller_regression <- function(dfreg, Roll_Dates){
        # Dsel <- Roll_Dates[[41]]
        Dsel <- Roll_Dates

        dfreg_filtered <- dfreg %>% filter(date %in% Dsel)

        if( nrow(dfreg_filtered) != Nsel) {
            warning(glue::glue("Dates for {unique(df_select$FundName)} not equal to 36 at start date: {Dsel[1]}"))
            return(NULL)
        }

        # Regression spec:
        lmreg <- lm(Returns ~ BM_Monthly, data = dfreg_filtered)

        # Pull Beta and create a table for the manager:
        Output <-
            lmreg %>% broom::tidy() %>% select(term, coef = estimate) %>%
            mutate(term = ifelse(grepl("Intercept", term), "Alpha",
                                 ifelse(grepl("BM_M", term), "Beta", NA))) %>%
            mutate(Manager = unique(dfreg_filtered$FundName), date = last(Dsel)) %>% spread(term, coef)

        Output

    }

    result_pm <-
        Roll_Dates %>% map_df(~Map_roller_regression(dfreg, .))

    result_pm

}

