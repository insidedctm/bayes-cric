library(rstan)

# Define the folder containing the .rds files
data_folder <- '~/PhD/cricket'

# Get a list of all .rds files in the folder
rds_files <- list.files(data_folder, pattern = '\\_fit\\.rds$', full.names = TRUE)

# Loop through each .rds file
for (rds_file in rds_files) {
  # Load the fit object
  fit <- readRDS(rds_file)
  
  # Print the class of the fit object
  cat("Processing:", basename(rds_file), "\n")
  cat("Fit class:", class(fit), "\n")
  print(fit)
  
  # Display a pairs plot for the parameters
  cat("Displaying pairs plot for:", basename(rds_file), "\n")
  pairs(fit, pars = c("mu_1", "mu_2", "L", "lp__"))  # Adjust parameters based on your model
  
  # Add a title to the pairs plot
  title(main = paste("Pairs Plot for", basename(rds_file)), line = 3.0)
}
