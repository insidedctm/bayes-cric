setwd("~/PhD/")

inns <- read.csv('~/PhD/cricket/fulton_test_innings_narrow.csv')
not_out_inns <- inns[inns$Dismissal %in% c('not out', 'retired notout'),]$Runs
out_inns <- inns[!(inns$Dismissal %in% c('not out', 'retired notout')),]$Runs
not_out_len <- length(not_out_inns)
out_len <- length(out_inns)

print(out_inns)

data <- list(N=out_len, out=as.array(out_inns), M=not_out_len, notout=as.array(not_out_inns))
print(data)

library(rstan)
options(mc.cores=4)

#fit <- stan(file = 'batsman_geometric_model.stan', data = data)
fit <- stan(file = 'bs_2017.stan', data = data)
print(fit)
plot(fit)
pairs(fit, pars = c("mu_2", "mu_1", "L", "lp__"))