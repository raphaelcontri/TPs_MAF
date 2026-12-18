library(aws.s3)



library(tidyverse)
library(FactoMineR)
library(factoextra)
library(janitor)# fonction clean_names

# Supprime l'objet uniquement s'il existe déjà pour éviter un warning/erreur
if (exists("donnees_brutes")) rm(donnees_brutes)

bucket_name <- "raphaelcontri"
file_path <- "datasetTPMAF2.csv" # Sans "s3://raphaelcontri/"

donnees_brutes <- aws.s3::s3read_using(
  FUN = read.csv, # Remplacement de readRDS par read.csv
  object = file_path,
  bucket = bucket_name,
  opts = list("region" = "")
)
