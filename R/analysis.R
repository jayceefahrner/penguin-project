# packages: this is a new RStudio session, so load them again
library(readr)
library(palmerpenguins)
library(ggplot2)
library(gert)

# make the folders for our project (see the layout above)
dir.create("data")     # raw data: saved once, never edited by hand
# the R/ folder for scripts was already made by create_project()
dir.create("output")   # plots and tables made by the scripts (ignored by Git in Ex 4)

# save the penguin data as our "raw data"
# (with base R: write.csv(penguins, "data/penguins.csv", row.names = FALSE))
write_csv(penguins, "data/penguins.csv")

# open a new script
usethis::edit_file("R/analysis.R")

# read the data
penguins <- read_csv("data/penguins.csv")

# mean body mass for each species
aggregate(body_mass_g ~ species, data = penguins, FUN = mean)

# mean body mass by species and sex
aggregate(body_mass_g ~ species + sex, data = penguins, FUN = mean)

# boxplot of body mass
p <- ggplot(penguins, aes(x = species, y = body_mass_g)) +
  geom_boxplot() +
  labs(x = "Species", y = "Body mass (g)")

# save the plot
ggsave("output/body_mass.png", p)

# check status
git_status()

# show what changed in the script
cat(git_diff()$patch)
