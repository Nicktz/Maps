
# This function plots rolling regs....

jitter_plotter_of_betas <- function(Rolling_Beta, Months_back = 120, Save = F, Loc = NULL){

    if( Save & is.null(Loc)) stop("If you want to Save, provide a location.")

    avg_beta <-
        Rolling_Beta %>%
        filter(date >= fmxdat::safe_month_min(last(date), N = Months_back)) %>%
        group_by(Manager) %>%
        filter(n() >= Months_back) %>%
        summarise(Beta = mean(Beta, na.rm=T))

    FD <-
        Rolling_Beta %>%
        filter(date >= fmxdat::safe_month_min(last(date), N = Months_back)) %>%
        filter(date == last(date)) %>% pull(date) %>%
        unique()

    gsav <-
        avg_beta %>%
        ggplot() +
        geom_boxplot(aes("Beta", Beta), alpha = 0.5, fill = '#0f70ee') +
        # geom_point(aes("Beta", Beta)) +
        geom_jitter(aes("Beta", Beta), size = 3) +
        # geom_jitter(aes("Beta", Beta, color = alphasign)) +
        # This sets the axis boundaries explicitly
        coord_cartesian(ylim = c(0,max(avg_beta$Beta))) +

        labs(title = glue::glue("Active Manager Rolling 3 Year Beta Averages since {format(FD, '%B %Y')}"),
             subtitle = "Beta wrt. FTSE/JSE Capped SWIX using rolling 3 year regression",
             x = "", y = "ASISA SA Active Equity Managers") +
        scale_y_continuous(labels = scales::percent_format(accuracy = 1), breaks = scales::pretty_breaks(10)) +
        fmxdat::theme_fmx()

    # To save the plot:

    if(Save){
        ggsave(filename = glue::glue('{Loc}/Beta_Boxplot.png'), plot = gsav, device = 'png', width = 12, height = 6)
    }

    gsav

}