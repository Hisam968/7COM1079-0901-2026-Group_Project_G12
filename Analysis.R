# =====================================================================
# 7COM1079 Team Research and Development Project (ds243)
# RQ: Is there a difference in mean food price inflation between
# Sub-Saharan Africa, MENA, and Asia & the Caribbean,
# from January 2008 to October 2023?
# MENA stands for Middle East and North Africa. It's a standard regional grouping that the World Bank and the IMF both use.
# =====================================================================

# ---------------------------------------------------------------------
# SECTION 1. Prepare the data                                   (Alif)
# ---------------------------------------------------------------------
df <- read.csv("data/raw/WLD_RTFP_country_2023-10-02.csv")
print(colnames(df))
print(nrow(df))

# Region of each country, by its ISO3 code (MENA = Middle East and North Africa)
df$region <- ifelse(df$ISO3 %in% c("IRQ", "LBN", "SYR", "YEM"), "MENA",
                    ifelse(df$ISO3 %in% c("AFG", "LAO", "MMR", "HTI"), "Asia & Caribbean",
                           "Sub-Saharan Africa"))
df$region <- factor(df$region, levels = c("Sub-Saharan Africa", "MENA", "Asia & Caribbean"))

# Remove rows with no inflation value (2007 has none: no earlier year to compare)
print(sum(is.na(df$Inflation)))
df <- subset(df, !is.na(Inflation))
print(nrow(df))
print(table(df$region))

dir.create("data/processed", showWarnings = FALSE)
write.csv(df, "data/processed/inflation_by_region.csv", row.names = FALSE)

# ---------------------------------------------------------------------
# SECTION 2. Descriptive statistics                         (Hisam)
# ---------------------------------------------------------------------
print(summary(df$Inflation))
print(sd(df$Inflation))


print(aggregate(Inflation ~ region, data = df, FUN = median))

print(aggregate(Inflation ~ region, data = df, FUN = mean))

print(aggregate(Inflation ~ region, data = df, FUN = sd))

# ---------------------------------------------------------------------
# SECTION 3. Figure 1 - histogram of inflation                 (Muiz)
# ---------------------------------------------------------------------
dir.create("figures", showWarnings = FALSE)
png("figures/fig1_histogram.png", width = 900, height = 650)
hist(df$Inflation,
     breaks = seq(-40, 380, by = 10),
     col = "lightgrey",
     main = "Figure 1. Food price inflation, Jan 2008 - Oct 2023 (25 countries)",
     xlab = "Year-on-year food price inflation (%)",
     ylab = "Number of months")
curve(dnorm(x, mean(df$Inflation), sd(df$Inflation)) * nrow(df) * 10,
      add = TRUE, col = "blue", lwd = 2)   # normal curve scaled to counts
abline(v = median(df$Inflation), col = "red", lwd = 2)
legend("topright",
       legend = c("Normal curve", "Median"),
       col = c("blue", "red"), lwd = 2, bty = "n")
dev.off()



# ---------------------------------------------------------------------
# SECTION 4. Figure 2 - boxplot by region (main plot)            (Latifi)
# ---------------------------------------------------------------------
region_cols <- c("steelblue", "tomato", "seagreen")
png("figures/fig2_boxplot_by_region.png", width = 900, height = 650)
boxplot(Inflation ~ region, data = df,
        col = region_cols,
        outpch = 16,                       # solid dots for outliers
        outcex = 0.6,                      # smaller dots
        outcol = rgb(0, 0, 0, 0.25),       # see-through, so overlapping dots don't form a black line
        main = "Figure 2. Food price inflation by region, Jan 2008 - Oct 2023",
        xlab = "Region",
        ylab = "Year-on-year food price inflation (%)")
abline(h = 0, lty = 2)
legend("topright",
       legend = paste(levels(df$region), " (n = ", table(df$region), " months)", sep = ""),
       fill = region_cols, bty = "n")
medians <- aggregate(Inflation ~ region, data = df, FUN = median)
upper   <- aggregate(Inflation ~ region, data = df, FUN = quantile, probs = 0.75)
text(1:3, medians$Inflation, labels = paste("median", format(round(medians$Inflation, 1), nsmall = 1)), pos = 3, font = 2)
dev.off()


# ---------------------------------------------------------------------
# SECTION 5. Summary table for the report                     (Marvin)
# ---------------------------------------------------------------------
summary_table <- aggregate(Inflation ~ region, data = df, FUN = median)
colnames(summary_table)[2] <- "median_inflation"
summary_table$mean_inflation <- aggregate(Inflation ~ region, data = df, FUN = mean)$Inflation
summary_table$n_months <- as.vector(table(df$region))
print(summary_table)
write.csv(summary_table, "figures/table1_summary_by_region.csv", row.names = FALSE)




# ---------------------------------------------------------------------
# SECTION 6. Hypothesis test                                 (ALIF)
# ---------------------------------------------------------------------
print(shapiro.test(df$Inflation))                       # normality check
print(pairwise.wilcox.test(df$Inflation, df$region))    # main test (decision tree)
print(kruskal.test(Inflation ~ region, data = df))      # supporting overall check

