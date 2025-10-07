srclib <<- "/Library/Srclib/R"
source(file.path(srclib, "init.R", fsep=.Platform$file.sep))

setwd("/Users/alvaroquijano/Documentos/Research/LHS002/scripts")

# Impute dataset
impute(name="Impute_BBDesign")

