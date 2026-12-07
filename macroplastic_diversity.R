library(vegan)
library(ggplot2)
library(ggsci)
library(dplyr)
library(stringr)
library(FD)
library(SYNCSA)
library(dunn.test)
library(tidyr)
library(scales)
library(patchwork)

#Read all data files ----
taxa_data <- read.csv("https://raw.githubusercontent.com/lks5985/macroplastic-25-26/refs/heads/main/Macroplastics_Taxa(TAXAABUND).csv")
functraits <- read.csv("https://raw.githubusercontent.com/lks5985/macroplastic-25-26/refs/heads/main/Macroplastics_Functional_Traits(TRAITS_NEW).csv")
pa_data <- read.csv("https://raw.githubusercontent.com/lks5985/macroplastic-25-26/refs/heads/main/Macroplastics_Functional_Traits(EDITED_PA).csv")
feed_bysub <- read.csv("https://raw.githubusercontent.com/lks5985/macroplastic-25-26/refs/heads/main/Macroplastics_Functional_Traits(FFGBYSUB).csv")
  feed_bysub2 <- feed_bysub[-(25:30), ]
chiro_abund <- read.csv("https://raw.githubusercontent.com/lks5985/macroplastic-25-26/refs/heads/main/Macroplastics_Functional_Traits(CHIROABUND).csv")
chiro_full_percent <- read.csv("https://raw.githubusercontent.com/lks5985/macroplastic-25-26/refs/heads/main/Macroplastics_Functional_Traits(CHIROPERCENTS)%20(1).csv")
bag_weights <- read.csv("https://raw.githubusercontent.com/lks5985/macroplastic-25-26/refs/heads/main/Bag%20weights(diff).csv")

#Alpha Diversity data ----
species_data <- taxa_data[, -c(1,2)]

taxa_richness <- rowSums(species_data > 0)
taxa_shannon <- diversity(species_data, index = "shannon")
taxa_simpson <- diversity(species_data, index = "simpson")


alpha_div_df <- data.frame(Site_id = taxa_data$site_id,
                           Substrate = taxa_data$substrate,
                           Richness = taxa_richness,
                           Shannon = taxa_shannon,
                           Simpson = taxa_simpson)

#replace underscores with spaces and capitalize letters ----
taxa_data$substrate <- str_replace_all(taxa_data$substrate, "_", " ")
taxa_data$substrate <- str_to_sentence(taxa_data$substrate)
taxa_data$substrate <- str_replace_all(taxa_data$substrate, "Ziploc", "Storage bag")
functraits_df$Substrate <- str_replace_all(functraits_df$Substrate, "_", " ")
functraits_df$Substrate <- str_to_sentence(functraits_df$Substrate)
functraits_df$Substrate <- str_replace_all(functraits_df$Substrate, "Ziploc", "Storage bag")
feed_bysub2$substrate <- str_replace_all(feed_bysub2$substrate, "_", " ")
feed_bysub2$substrate <- str_to_sentence(feed_bysub2$substrate)
feed_bysub2$substrate <- str_replace_all(feed_bysub2$substrate, "Ziploc", "Storage bag")
chiro_full_percent$subfam <- str_replace_all(chiro_full_percent$subfam, "_", " ")
chiro_full_percent$subfam <- str_to_sentence(chiro_full_percent$subfam)
chiro_full_percent$substrate <- str_replace_all(chiro_full_percent$substrate, "_", " ")
chiro_full_percent$substrate <- str_to_sentence(chiro_full_percent$substrate)
chiro_full_percent$substrate <- str_replace_all(chiro_full_percent$substrate, "Ziploc", "Storage bag")
bag_weights$treatment <- str_replace_all(bag_weights$treatment, "_", " ")
bag_weights$treatment <- str_to_sentence(bag_weights$treatment)
bag_weights$treatment <- str_replace_all(bag_weights$treatment, "Ziploc", "Storage bag")


#Test for normality of alpha diversity ----
shapiro.test(taxa_richness)
shapiro.test(taxa_shannon)
shapiro.test(taxa_simpson)


#ANOVA for alpha diversity ----
richness.aov <- aov(taxa_richness ~ substrate, data = taxa_data)
summary(richness.aov)

shannon.aov <- aov(taxa_shannon ~ substrate, data = taxa_data)
summary(shannon.aov)

simpson.aov <- aov(taxa_simpson ~ substrate, data = taxa_data)
summary(simpson.aov)


#ANOVA post-hoc test (TukeyHSD) ----
tukey_richness <- TukeyHSD(richness.aov)
print(tukey_richness)

tukey_shannon <- TukeyHSD(shannon.aov)
print(tukey_shannon)

tukey_simpson <- TukeyHSD(simpson.aov)
print(tukey_simpson)

#Theme For Simpsons, Shannon, Richness ----
theme_div <- function() {
  theme_minimal() +
    theme(plot.title = element_text(family = "Times", face = "plain", size = 18, 
                                color = "black", 
                                margin = margin(b = 10),
                                hjust = 0.5),
      
      axis.title = element_text(family = "Times", face = "plain", size = 8, color = "black"),
      axis.text = element_text(family = "Times", size = 8, color = "black"),
      
      panel.grid.major = element_blank(),
      panel.grid.minor = element_blank(),
      axis.ticks.y = element_line(),
      
      axis.line.x = element_line(color = "black", linewidth = 0.4),
      axis.line.y = element_line(color = "black", linewidth = 0.4),
      
      legend.position = "top",
      legend.justification = "center",
      legend.title = element_text(family = "Times", face = "plain", size = 8),
      legend.text = element_text(family = "Times", size = 8)
    )
}


#Theme for NMDS ----
nmds_theme <- function() {
  theme_minimal() +
    theme(plot.title = element_text(family = "Times", face = "plain", size = 18, 
                                    color = "black", 
                                    margin = margin(b = 10),
                                    hjust = 0.5),
          
          axis.title = element_text(family = "Times", face = "plain", size = 8, color = "black"),
          axis.text = element_text(family = "Times", size = 8, color = "black"),
          
          panel.grid.major = element_blank(),
          panel.grid.minor = element_blank(),
          axis.ticks.y = element_line(),
          axis.ticks.x = element_line(),
          
          panel.border = element_rect(
            color = "black",
            fill = NA,
            linewidth = 0.5
          ),
          
          legend.position = "bottom",
          legend.justification = "center",
          legend.title = element_blank(),
          legend.text = element_text(family = "Times", size = 8),
          legend.key.size = unit(0.2, "cm")
    )
}


#richness and shannon combined plot ----
sig_labels <- data.frame(
  substrate = c("Compostable", "Trash  bag", "Mixed", "Grocery bag", "Leaf litter", "Storage bag"),
  label     = c("ab", "ab", "ab", "ab", "a", "b")
)

label_pos <- taxa_data %>%
  group_by(substrate) %>%
  summarise(y_pos = max(taxa_richness, na.rm = TRUE)) %>%
  left_join(sig_labels, by = "substrate")

p1 <- ggplot(taxa_data, aes(x=substrate, y=taxa_richness)) +
  geom_boxplot(outlier.color = "#888888", outlier.shape = 1, color = "#333333") +
  geom_text(
    data = label_pos,
    aes(x = substrate, y = y_pos, label = label),
    vjust = -1.2,
    size = 2.8,
    family = "Arial",
    inherit.aes = FALSE
  ) +
  scale_y_continuous(
    breaks = seq(0, 17.5, by = 2.5),
    expand = expansion(mult = c(0.05, 0.3))
  ) +
  labs(
    x = "Substrate Type",
    y = "Taxa Richness") +
  theme_div() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

p2 <- ggplot(taxa_data, aes(x=substrate, y=taxa_shannon)) +
  geom_boxplot(outlier.color = "#888888", outlier.shape = 1, color = "#333333") +
  labs(
    x = "Substrate Type",
    y = "Shannon Diversity") +
  scale_y_continuous(
    breaks = seq(0, 2.4, by = 0.2)) +
  theme_div() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

combined_plot <- (p1 / p2) +
  plot_layout(axis_titles = "collect") +
  plot_annotation(tag_levels = "A") &
  theme(
    axis.title.x = element_text(
      margin = margin(t = 15)
    ),
    plot.tag.position = c(0.2, .98),
    plot.tag = element_text(
      size = 10,
      family = "Times",
      face = "plain"
    )
  )

combined_plot

ggsave(filename = "shannonrichness7.tiff", 
       plot = combined_plot, device = "tiff", 
       width = 8.4, height = 15, 
       units = "cm", 
       dpi = 800, 
       compression = "lzw", 
       bg = "white" )
ggsave(filename = "shannonrichness7.png", 
       plot = combined_plot, device = "png", 
       width = 8.4, height = 15, 
       units = "cm", 
       dpi = 800, 
       bg = "white" )

#PERMANOVA ----
permanova <- adonis2(
  species_data ~ substrate,
  data = taxa_data,
  method = "bray",
  permutations = 999
)

permanova

#test homogeneity of dispersion ---- 
dist_matrix <- vegdist(species_data, method = "bray")

dispersion <- betadisper(
  dist_matrix,
  taxa_data$substrate
)

anova(dispersion)

#NMDS calculation ----
set.seed(1)
nmds_plot <- metaMDS(dist_matrix, 
                     distance = "bray",
                     engine = "monoMDS",
                     k = 2,
                     weakties = TRUE,
                     model = "global",
                     maxit = 300,
                     try = 40,
                     trymax = 100,
                     wascores = FALSE)
print(nmds_plot)

stressplot(nmds_plot)

nm_scores <- as.data.frame(scores(nmds_plot, display = "sites"))
nm_scores$substrate <- taxa_data$substrate

#NMDS1 vs NMDS2 ----
nmds_plot_new <- ggplot(nm_scores, aes(x = NMDS1, y = NMDS2, color = substrate)) +
  geom_point(size = 2, alpha = 1) +
  stat_ellipse(aes(fill = substrate), geom = "polygon", alpha = 0.04, show.legend = FALSE) +
  scale_fill_simpsons() +
  scale_color_simpsons() +
  scale_y_continuous(
    breaks = seq(-1, 1.5, by = 0.5)) +
  scale_x_continuous(
    breaks = seq(-1, 1.5, by = 0.5)) +
  nmds_theme()

nmds_plot_new
ggsave(filename = "nmds1.tiff", 
       plot = nmds_plot_new, device = "tiff", 
       width = 8.4, height = 9, 
       units = "cm", 
       dpi = 800, 
       compression = "lzw", 
       bg = "white" )
ggsave(filename = "nmds1.png", 
       plot = nmds_plot_new, device = "png", 
       width = 8.4, height = 9, 
       units = "cm", 
       dpi = 800, 
       bg = "white" )

#Functional trait data preparation ----
rownames(functraits) <- functraits[,1] 
functraits <- functraits[,-1]

functraits$body.size <- ifelse(functraits$body.size == 1, 4.5,   # Midpoint of 0-9cm
                               ifelse(functraits$body.size == 2, 12.5,  # Midpoint of 9-16cm
                                      ifelse(functraits$body.size == 3, 20.0,  # Estimated mean for >16cm
                                             NA)))

functraits$body.size <- as.numeric(functraits$body.size)
functraits$locomotion <- as.factor(functraits$locomotion)
functraits$diapause <- as.factor(functraits$diapause)
functraits$ffg <- as.factor(functraits$ffg)
functraits$respiration <- as.factor(functraits$respiration)
functraits$dispersal <- as.factor(functraits$dispersal)
functraits$voltinism <- as.factor(functraits$voltinism)


rownames(pa_data) <- pa_data[,1]
pa_data <- pa_data[,-1]

pa_data <- as.matrix(pa_data)
class(pa_data) <- "numeric"

# CRITICAL CHECK: Matching Names
functraits <- functraits[sort(rownames(functraits)), ]
pa_data <- pa_data[, sort(colnames(pa_data))]

all(colnames(pa_data) == rownames(functraits)) # Must return TRUE

#dbFD ----
fd_results <- dbFD(functraits, pa_data, w.abun = TRUE)

print(fd_results)
#SYNCSA ----
syncsa_results <- rao.diversity(comm = pa_data, traits = functraits)

print(syncsa_results)


#functional traits data frame ----
functraits_df <- data.frame(
  Substrate = taxa_data$substrate,
  Rebar = taxa_data$site_id,
  FDis = fd_results$FDis,
  FRic = fd_results$FRic,
  FRed = syncsa_results$FunRedundancy,
  FRao = syncsa_results$FunRao,
  CWM = fd_results$CWM
  )

#Test for normality of functional trait data ----
shapiro.test(fd_results$FDis) 
shapiro.test(fd_results$FRic) 
shapiro.test(syncsa_results$FunRedundancy) 
shapiro.test(syncsa_results$FunRao) 

#ANOVA for Functional Redundancy/Rao's ----
funred.aov <- aov(FRed ~ Substrate, data = functraits_df)
summary(funred.aov)
rao.aov <- aov(FRao ~ Substrate, data = functraits_df)
summary(rao.aov)

#Tukey for Functional Redundancy/Rao's ----
tukey_funred <- TukeyHSD(funred.aov)
print(tukey_funred)
tukey_rao <- TukeyHSD(rao.aov)
print(tukey_rao)

#CWM ----
cwm_long <- functraits_df %>%
  mutate(across(starts_with("CWM"), ~as.numeric(as.character(.)))) %>%
  pivot_longer(
    cols = starts_with("CWM"),
    names_to = "Trait", 
    values_to = "Value"
  )

ggplot(cwm_long, aes(x = Substrate, y = Value, fill = Substrate)) +
  geom_boxplot(outlier.shape = 21, outlier.fill = "white") +
  # Create a separate panel for each trait
  facet_wrap(~Trait, scales = "free_y") + 
  labs(title = "Community Weighted Means by Substrate",
       y = "CWM Value",
       x = "Substrate Type") +
  theme(legend.position = "none",
        axis.text.x = element_text(angle = 45, hjust = 1))


#FRed and FRao ----
frao <- ggplot(functraits_df, aes(x=Substrate, y=functraits_df$FRao)) +
  geom_boxplot(outlier.color = "#888888", outlier.shape = 1, color = "#333333") +
  labs(
    x = "Substrate Type",
    y = "Rao's Q") +
  theme_div() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

fred <- ggplot(functraits_df, aes(x=Substrate, y=functraits_df$FRed)) +
  geom_boxplot(outlier.color = "#888888", outlier.shape = 1, color = "#333333") +
  labs(
    x = "Substrate Type",
    y = "Functional Redundancy") +
  theme_div() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

redrao <- frao / fred + 
  plot_layout(axis_titles = "collect") +
  plot_annotation(tag_levels = "A") &
  theme(
    axis.title.x = element_text(
      margin = margin(t = 15)
    ),
    plot.tag.position = c(0.2, .98),
    plot.tag = element_text(
      size = 10,
      family = "Times",
      face = "plain"
    )
  )

ggsave(filename = "funredrao.tiff", 
       plot = redrao, device = "tiff", 
       width = 8.4, height = 15, 
       units = "cm", 
       dpi = 800, 
       compression = "lzw", 
       bg = "white" )
ggsave(filename = "funredrao.png", 
       plot = redrao, device = "png", 
       width = 8.4, height = 15, 
       units = "cm", 
       dpi = 800, 
       bg = "white" )

#Percent feeding guilds by substrate ----
feedgrps <- ggplot(feed_bysub2, aes(x = substrate, y = count, fill = as.factor(feed))) +
  geom_col(position = "fill") + 
  scale_y_continuous(labels = scales::percent) +
  scale_fill_npg(
    name = "Feeding Group",
    labels = c("1" = "Collector/Gatherer", 
               "2" = "Shredder", 
               "3" = "Scraper/Grazer", 
               "4" = "Filter Feeder",
               "6" = "Piercer Predator",
               "7" = "Engulfer")
  ) +
  labs(
    x = "Substrate Type",
    y = "Percent of Total",
    fill = "Feeding Group") +
  theme_div() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1),
        aspect.ratio = 1.25,
        legend.position = "bottom",
        legend.justification = "center",
        legend.key.size = unit(0.4, "cm")) + 
  guides(fill = guide_legend(
    nrow = 3,
    byrow = TRUE
  )
  )

feedgrps

kruskal.test(count ~ substrate, data = feed_bysub2)

ggsave(filename = "feedgrps6.tiff", 
       plot = feedgrps, device = "tiff", 
       width = 8.4, height = 10, 
       units = "cm", 
       dpi = 800, 
       compression = "lzw", 
       bg = "white" )
ggsave(filename = "feedgrps.png", 
       plot = feedgrps, device = "png", 
       width = 8.4, height = 15, 
       units = "cm", 
       dpi = 800, 
       bg = "white" )

#chiro abundance by substrate ----
ggplot(chiro_abund, aes(x = substrate, y = abundance, fill = subfam)) +
  geom_col(outlier.size = 1.5, alpha = 0.8) +
  theme_div() +
  facet_wrap(~subfam, scales = "free_y") +
  labs(
    title = "Total Abundance of Chironomidae by Substrate",
    x = "Substrate Type",
    y = "Abundance (count)",
    fill = "Subfamily"
  ) +
  theme(
    strip.text = element_text(family = "Times", face = "bold"),
    plot.title = element_text(hjust = 0.5, face = "bold", size = 14),
    axis.title = element_text(face = "bold"),
    legend.position = "right",
    axis.text.x = element_text(angle = 45, hjust = 1) 
  )

#Percent chironomids out of all taxa collected ----
chiro_full_percent |>
  mutate(
    subfam = as.character(subfam),
    subfam = ifelse(subfam == "Other", "Non-chironomid taxa", subfam),
    subfam = factor(subfam, levels = c(sort(setdiff(unique(subfam), "Non-chironomid taxa")), "Non-chironomid taxa"))
  ) |>
  ggplot(aes(x = substrate, y = abundance, fill = subfam)) +
  geom_bar(stat = "identity", position = "fill", width = 0.6) +
  scale_y_continuous(labels = scales::percent) +
  labs(
    title = "Proportional Abundance of Chironomidae by Substrate",
    x = "Substrate Type",
    y = "Percent Abundance",
    fill = "Taxonomic Group"
  ) +
  theme_div() +
  scale_fill_simpsons()

shapiro.test(chiro_full_percent$abundance)
kruskal.test(abundance ~ substrate, data = chiro_full_percent)

#Bag Weights ----
shapiro.test(bag_weights$weight_diff) #data is NOT normal (p< 0.05)

weight.kw <- kruskal.test(weight_diff ~ treatment, data = bag_weights)
print(weight.kw)

weight.dunn <- dunn.test(bag_weights$weight_diff, bag_weights$treatment, method = "bonferroni")
print(weight.dunn)

weight_labels <- data.frame(
  treatment = c("Compostable", "Trash bag", "Mixed", 
                "Grocery bag", "Leaf litter", "Storage bag"),
  label = c("ab", "ab", "ab", "a", "b", "b")
)

label_pos2 <- bag_weights %>%
  group_by(treatment) %>%
  summarise(
    y_pos = max(weight_diff, na.rm = TRUE) + 5,
    .groups = "drop"
  ) %>%
  left_join(weight_labels, by = "treatment")

weight_plot <- ggplot(bag_weights, aes(x = treatment, y = weight_diff)) +
  geom_jitter(width = 0.08, size = 2, shape = 1) +
  stat_summary(
    fun = mean,
    geom = "point",
    shape = 18,
    size = 4
  ) +
  geom_hline(yintercept = 0, linetype = "dashed") +
  geom_text(
    data = label_pos2,
    aes(x = treatment, y = y_pos, label = label),
    inherit.aes = FALSE,
    size = 2.8
  ) +
  labs(
    x = "Substrate Type",
    y = "Weight Difference (g)"
  ) +
  theme_div() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

weight_plot

ggsave(filename = "bagweights1.tiff", 
       plot = weight_plot, device = "tiff", 
       width = 8.4, height = 9, 
       units = "cm", 
       dpi = 800, 
       compression = "lzw", 
       bg = "white" )
ggsave(filename = "bagweights.png", 
       plot = weight_plot, device = "png", 
       width = 8.4, height = 9, 
       units = "cm", 
       dpi = 800, 
       bg = "white" )
