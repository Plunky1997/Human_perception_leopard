############################# Human perception on Human-leopard interaction
### in three different locations in Sri Lanka #############################


packages <- c("tidyverse",
              "polycor",
              "psych",
              "ggcorrplot",
              "cSEM",
              "pwr")


installed <- packages %in% rownames(installed.packages())

if (any(!installed)) {
  install.packages(packages[!installed])
}



library(tidyverse)
library(polycor)
library(psych)
library(ggcorrplot)
library(cSEM)
library(pwr)

## get the data


main <- read.csv("Main.csv")

str(main)

## select the needed variables

## ID, BH, GCS, DA, EN, ST, HLC, HL, CDG, DC, RC, ALA, RS, Location, 

main |> 
  select(ID,
         BH, 
         GCS, 
         DA, 
         EN, 
         ST, 
         HLC, 
         HL, 
         CDG, 
         DC, 
         RC, 
         ALA, 
         RS, 
         Location) -> main_2


str(main_2)

unique(main_2$ID)
unique(main_2$Location)
## 4 is where the leopard was correctly identified





convert <- function(x){
  if_else(x == "Yes", 1, 0)
}

main_2 |> 
  mutate(ID = case_when(
    ID == "4" ~ 1,
    TRUE ~ 0
  )) |> 
  mutate(across(BH:RS, convert)) |> 
  mutate(Location = case_when(
    Location == "Dik Oya" ~ "Dik_oya",
    Location == "Morning Site" ~ "Morning_Site",
    TRUE ~ Location
  )) -> cleaned_df


###### now try exploratory factor analysis ####

## get the predictor variables out to conduct the analysis

cleaned_df |> 
  select(-Location) -> leo_2


## creat the corelation metric. Her we will be using the polychoric corelation
## as we have dichotomous data


leo_poly_cor <- polychoric(leo_2)



ggcorrplot(leo_poly_cor$rho) 

cortest.bartlett(leo_poly_cor$rho)

KMO(leo_poly_cor$rho)

leo_poly_cor$rho

## this has 0.15
##this means that we cannot conduct the factor analysis and the variables
## are not corelated to each other

## go for the composite based model

str(cleaned_df)


cleaned_df |> 
  mutate(Location = as.factor(Location),
         Location = relevel(Location, ref = "Morning_Site")) -> cleaned_df


str(cleaned_df)

## get the dummy code for the location


dummy <- model.matrix(~ Location, data = cleaned_df)


# Remove intercept column.. here I'm considering the morning site as my reference

dummy <- dummy[, -1]


colnames(dummy)


cleaned_df |> 
  bind_cols(as.data.frame(dummy)) |> 
  select(-Location) |> 
  rename("Dik_oya" = "LocationDik_oya",
         "Norwood" = "LocationNorwood",
         "Venture" = "LocationVenture")-> cleaned_df_2



model <- "

# Structural Model

KNOW ~ DIK + NOR + VEN

INTE ~ DIK + NOR + VEN 

MANA ~ DIK + NOR + VEN

# measurement model

DIK <~ Dik_oya

NOR <~ Norwood

VEN <~ Venture


#Composite model

KNOW <~ ID + BH + GCS

INTE <~ DA + EN + ST + HLC + HL

MANA <~ CDG + DC + RC + ALA + RS

"


comp_3 <-cSEM::csem(.data = cleaned_df_2, .model = model,
                    .resample_method = "bootstrap",
                    .seed = 1234,
                    .R = 10000)


summarize(comp_3)

### getting the sample size required to calculate the composite based SEM




pwr.f2.test(u = 3, f2 = 0.15, sig.level = 0.05, power = 0.95)

ceiling(3 + 114.4602 + 1)

## 119 was the minimum sample size needed and we have 

## test for the non response bias for each location

cleaned_df_2 |> 
  select(-c(Norwood:Dik_oya)) |> 
  mutate(Location = cleaned_df$Location) -> cleaned_df_3

cleaned_df_3 |> 
  group_by(Location) |> 
  group_split() -> split_list

prim_row <- ceiling(nrow(split_list[[1]])/2)

rest <- (nrow(split_list[[1]])- prim_row)+1  

Dik_oya_first <- split_list[[1]][1:prim_row, ]

Dik_oya_last <- split_list[[1]][rest:nrow(split_list[[1]]), ]

first <- list()


last <- list()


for(i in 1:4){
  
  prim_row <- ceiling(nrow(split_list[[i]])/2)
  
  rest <- (nrow(split_list[[i]])- prim_row)+1  
  
  first[[unique(split_list[[i]]$Location)]] <- split_list[[i]][1:prim_row, ]
  
  last[[unique(split_list[[i]]$Location)]] <- split_list[[i]][rest:nrow(split_list[[i]]), ]
}





## for dik oya data

mcnerm_dik <- list()

for(nam in colnames(first[[1]])){
  
  if(nam == "Location") next
  
  tab <- table(factor(first[[1]][[nam]], levels = c(0,1)), 
               factor(last[[1]][[nam]], levels = c(0,1)))
  
  mcnerm_dik[[nam]] <- mcnemar.test(tab)
  
}

mcnerm_dik



table(first[[1]]$ID,  
      last[[1]]$ID)

## for Dik oya CDG showed that bias


### Morning Site

mcnerm_morn <- list()

for(nam in colnames(first[[2]])){
  
  if(nam == "Location") next
  
  tab <- table(factor(first[[2]][[nam]], levels = c(0,1)), 
               factor(last[[2]][[nam]], levels = c(0,1)))
  
  mcnerm_morn[[nam]] <- mcnemar.test(tab)
  
  cat(nam)
  
}


mcnerm_morn

## for this has the ID has tha bias


## Norwood


mcnerm_nor <- list()

for(nam in colnames(first[[3]])){
  
  if(nam == "Location") next
  
  tab <- table(factor(first[[3]][[nam]], levels = c(0,1)), 
               factor(last[[3]][[nam]], levels = c(0,1)))
  
  mcnerm_nor[[nam]] <- mcnemar.test(tab)
  
  cat(nam)
  
}

mcnerm_nor


## it is fine

## Venture


mcnerm_ven <- list()

for(nam in colnames(first[[4]])){
  
  if(nam == "Location") next
  
  tab <- table(factor(first[[4]][[nam]], levels = c(0,1)), 
               factor(last[[4]][[nam]], levels = c(0,1)))
  
  mcnerm_ven[[nam]] <- mcnemar.test(tab)
  
  cat(nam)
  
}

mcnerm_ven

### for the DIK oya, we had the bias in 

mcnerm_dik

# No any

mcnerm_morn

#HL, ST, 

mcnerm_nor

#CDG, 

mcnerm_ven


## comp three would do the job, a slight bias may affect for the results
## but not that significant for any variables, all the variables didn't
## show less thant 0.01, SO I would keep these variables in the
## model and use that

asses_comp <- assess(comp_3)

asses_comp
summarize(comp_3)

write.csv(asses_comp$Effects$Total_effect, here::here("total_effect.csv"))



summary_comp <-  summarize(comp_3)



names_comp_sum <- names(summary_comp$Estimates)

names_comp_sum

write.csv(as.data.frame(summary_comp$Estimates[["Path_estimates"]]), 
          here::here(paste("Path_estimates", ".csv")))


for (nam in names_comp_sum) {

  cat("Writing:", nam, "\n")
  
  tryCatch({write.csv(as.data.frame(summary_comp$Estimates[[nam]]), 
                     here::here(paste(nam, ".csv")),
                     row.names = F)}, 
           error = function(e){
             
             message("Failed for ", nam, ": ", e$message)
           })
    
}


plot_df <- tibble::tribble(
  ~outcome, ~predictor, ~Estimate, ~lwr, ~upr,
  
  # KNOW
  "KNOW", "DIK", 0.3385, -0.3222,  0.5812,
  "KNOW", "NOR", 0.3682, -0.4177,  0.5837,
  "KNOW", "VEN", 0.4384, -0.5363,  0.6341,
  
  # INTE
  "INTE", "DIK", 0.8242,  0.6236,  1.0211,
  "INTE", "NOR", 1.0438,  0.9231,  1.1860,
  "INTE", "VEN", 0.7384,  0.5685,  0.9169,
  
  # MANA
  "MANA", "DIK", 0.7424,  0.5304,  0.8865,
  "MANA", "NOR", 0.3099,  0.0704,  0.5108,
  "MANA", "VEN", 0.0468, -0.1905,  0.2128
) %>%
  mutate(
    predictor = factor(predictor, levels = c("DIK","NOR","VEN")),
    outcome   = factor(outcome,   levels = c("KNOW","INTE","MANA"))
  )

ggplot(plot_df, aes(x = Estimate, y = predictor)) +
  geom_vline(xintercept = 0, linetype = "dashed", colour = "grey40") +
  geom_point(size = 3) +
  geom_errorbarh(aes(xmin = lwr, xmax = upr), height = 0.2) +
  facet_wrap(~ outcome, scales = "free_x") +
  scale_y_discrete(labels = c(
    "VEN" = "Venture",
    "NOR" = "Norwood",
    "DIK" = "Dik-oya"
  ))+
  labs(
    x = "Path estimate",
    y = "Location"
  ) +
  theme_bw() +
  theme(
    strip.background = element_blank(),
    strip.text = element_text(face = "bold", 
                              size = 18),
    axis.text.y = element_text(face = "bold"),
    axis.title = element_text(size = 23),
    axis.text = element_text(size = 18)
  )



ggsave(here::here("CF_Figure1.jpg"),
       dpi = 600,
       units = "in",
       height = 8,
       width = 14)


path_plot <- plot(comp_3)

rm(out)

cSEM::savePlot(path_plot, "path_plot_4.png")

##################### Done ######################