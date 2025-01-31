//
// This Stan program defines a simple model, with a
// vector of values 'y' modeled as normally distributed
// with mean 'mu' and standard deviation 'sigma'.
//
// Learn more about model development with Stan at:
//
//    http://mc-stan.org/users/interfaces/rstan.html
//    https://github.com/stan-dev/rstan/wiki/RStan-Getting-Started
//

// The input data is a vector 'y' of length 'N'.
data {
  int<lower=0> N;
  array[N] int out;
  int<lower=0> M;
  array[M] int notout;
}

// The parameters accepted by the model. Our model
// accepts two parameters 'mu' and 'sigma'.
parameters {
  real<lower=5,upper=200> mu; // range of batting average
}

// define h
transformed parameters {
  real h;
  h = 1/(mu + 1);
}
// The model to be estimated. 
model {
  for (i in 1:N) {
    for (j in 0:out[i]-1) {
      target += log(1 - h);
    }
    target += log(h);
  }
    
  for (i in 1:M) {
    for (j in 0:notout[i]-1) {
      target += log(1 - h);
    }
  }
    
  mu ~ normal(50, 20);
}

