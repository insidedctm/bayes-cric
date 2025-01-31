setwd('~/PhD/')

library(rstan)
options(mc.cores = parallel::detectCores())  # Use all available cores

# Define the folder containing the input data files
data_folder <- '~/PhD/cricket'

# Get a list of all `.txt` files in the folder
filenames <- list.files(data_folder, pattern = '\\.csv$', full.names = TRUE)

# Loop through each file
for (file_path in filenames) {
  # Extract the base filename (e.g., "waugh.txt")
  base_filename <- basename(file_path)
  
  # Read in the data
  inns <- read.csv(file_path)
  
  # Separate "not out" and "out" innings
  not_out_inns <- inns[inns$Dismissal %in% c('not out', 'retired notout'),]$Runs
  out_inns <- inns[!(inns$Dismissal %in% c('not out', 'retired notout')),]$Runs
  
  # Get lengths
  not_out_len <- length(not_out_inns)
  out_len <- length(out_inns)
  
  # Print a summary for verification
  cat("Running model for:", base_filename, "\n")
  cat("Out innings:", out_inns, "\n")
  
  # Prepare data for Stan model
  data <- list(
    N = out_len, 
    out = as.array(out_inns), 
    M = not_out_len, 
    notout = as.array(not_out_inns))
  
  # Run the Stan model
  fit <- stan(file = 'bs_2017.stan', data = data)
  
  # Save the results for each cricketer
  saveRDS(fit, file = file.path(data_folder, paste0(sub(".txt", "", base_filename), "_fit.rds")))
  
  cat("Model completed for:", base_filename, "\n")
}
