setwd('~/PhD/')

data <- list(N=1, x=1)

library(rstan)
options(mc.cores=4)

fit <- stan(file = 'prior_predictive_check.stan', data = data, algorithm="Fixed_param")

print(fit)

samples <- extract(fit)
hist(samples$mu1)
hist(samples$mu2)