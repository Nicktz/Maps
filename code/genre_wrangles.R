genre_wrangles <- function(genres, TopQtiles = 0.8, BotQtiles = 0.2){
    # genre_sel <- genres[[1]]
    genre_sel <- genres

    result <-
        genre_sel %>% summarise(Songs = n(),

                                energy_high = quantile(energy, TopQtiles),
                                energy_low = quantile(energy, BotQtiles),

                                dance_high = quantile(danceability , TopQtiles),
                                dance_low = quantile(danceability , BotQtiles),

                                loudness_high = quantile(loudness , TopQtiles),
                                loudness_low = quantile(loudness , BotQtiles)

        ) %>% mutate(Genre = unique(genre_sel$genre)) %>%
        gather(which, value, contains(c("low", "high")))

}
