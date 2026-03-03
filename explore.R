library(tidyverse)

read_csv("https://docs.google.com/spreadsheets/d/e/2PACX-1vQQmTGih0DkKZOuU47Xkq5AegJ6HIkjfd5x1yXxuxFmWt2LE1ccuxABfnOEj3sVCZ_8YFMyIfWKZMXW/pub?output=csv")
logged_data <- read.csv("https://docs.google.com/spreadsheets/d/e/2PACX-1vQQmTGih0DkKZOuU47Xkq5AegJ6HIkjfd5x1yXxuxFmWt2LE1ccuxABfnOEj3sVCZ_8YFMyIfWKZMXW/pub?output=csv")

latest_data <- logged_data %>%
  rename(
    timestamp = 1,
    posts_to_ad = 2,
    educational_or_news = 3,
    memes = 4,
    posts_from_followers = 5,
    sport_or_gaming = 6,
    ad_content = 7,
    useful_rate = 8
  
    )


glimpse(latest_data)
summary(latest_data)


summary_stats <- list(
  avg_posts = mean(latest_data$posts_to_ad, na.rm = TRUE),
  avg_rating = mean(latest_data$useful_rate, na.rm = TRUE),
  min_posts = min(latest_data$posts_to_ad, na.rm = TRUE),
  max_rating = max(latest_data$useful_rate, na.rm = TRUE)
)

ggplot(latest_data, aes(x = posts_to_ad)) +
  geom_bar(fill = "steelblue") +
  labs(title = "Distribution of Posts Scrolled Before Seeing Ads",
       x = "Number of Posts Scrolled",
       y = "Count")

# Bar Chart 2: Distribution of usefulness ratings
ggplot(latest_data, aes(x = useful_rate)) +
  geom_bar(fill = "coral") +
  labs(title = "Distribution of Advertisement Usefulness Ratings",
       x = "Usefulness Rating (1-10)",
       y = "Count")

# Bar Chart 3: Average usefulness by posts scrolled (for exploration)
ggplot(latest_data, aes(x = factor(posts_to_ad), y = useful_rate)) +
  geom_bar(stat = "summary", fun = "mean", fill = "purple") +
  labs(title = "Average Usefulness by Posts Scrolled",
       x = "Number of Posts Scrolled",
       y = "Average Usefulness Rating")
