srclib <<- "/Library/Srclib/R"
source(file.path(srclib, "init.R", fsep=.Platform$file.sep))

setwd("/Users/alvaroquijano/Documentos/Research/LHS002/scripts")

# iveware examples - R version
library(haven)
library(dplyr)

# import the input datasets
data_lhs0002 <- read_sas("../data/derived/lhs000101_24aug25.sas7bdat")
data_lhs0002 <- data_lhs0002 %>% select(region, strata, psu, weight, urban, child_sex, time_months_c6, is_alive, birth_order_spacing_c5, birth_weight, preterm_birth, mage_birth_c3, meduc_c3, ethnicity_c3, any_substance_use , wealth_index_c3, anc_quality_score)
save(data_lhs0002, file="../data/derived/lhs0002.rda")

# Run iveware
# Finite Population Bayesian Bootstrap
bbdesign(name="bbdesign")

