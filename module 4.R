#Install packages to help with visualization
install.packages("readr")

install.packages("ggplot2")


#Load the libraries
library(ggplot2)
library(readr)
#Read the data form the csv
df <- read_csv("J:/Nexford/R and Python/Module 4/Netflix_shows_movies/netflix_data.csv")

df$rating[is.na(df$rating)] <- "Unknown"
#Plot the data with the help of ggplot
ggplot(df, aes(x = rating)) +
  geom_bar(fill = "lightblue") +
  coord_flip() +
  labs(title = "Ratings Distribution")
