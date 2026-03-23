
Plotting_music_catogories <- function(cats, Save = F){

    # catsel <- cats[[1]]
    catsel <- cats

    library(colorspace)

    # Generate 30 pastel hues
    pastel_cols <- qualitative_hcl(30, palette = "Pastel")

    message(glue::glue("Starting to plot: {unique(catsel$which)}"))

    gsav <-
        catsel %>%
        ggplot() +
        # use 'reorder' below to order by value...
        geom_bar(aes( value, reorder(Genre, value), fill = Genre), stat = "identity", position = "dodge") +
        # We have the guides on the y-axis...
        guides(fill = "none") +
        # Labels
        labs(x = "Score", y = "Genre",
             # Note below - I use 'toupper' to make all uppercase.
             title = glue::glue("Category Comparison: {toupper(gsub('_', ' ', unique(catsel$which)))}"),
             # Note the conditional statement below:
             subtitle = glue::glue("This shows the {ifelse(grepl('_high', unique(catsel$which)), 'top', 'bottom')} quartile level per genre"), caption = "Source: Spotify") +
        # Themes:
        fmxdat::theme_fmx(title.size = ggpts(40),
                          subtitle.size = ggpts(38),
                          CustomCaption = T)

    # Now sav:

    if(Save){
        ggsave(filename = glue::glue('Plots/{unique(catsel$which)}.png'), plot = gsav,
               device = 'png', width = 12, height = 6)
    }

}

