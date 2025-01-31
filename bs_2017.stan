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

// Lara mu_1 = 15.1, mu_2 = 61.8, L = 6.1
// C = mu_1 / mu_2, D = L / mu_2
functions{
  real h(int x, real mu_2, real C, real D){
    
    return 1/(mu_2 + mu_2*(C - 1)*exp(-x/(D*mu_2)) + 1);
  }
  
}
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
  real<lower=0> mu_2; // range of batting average
  real<lower=0, upper=1> C;
  real<lower=0, upper=1> D;
}


// The model to be estimated. 
model {
  for (i in 1:N) {
    for (j in 0:out[i]-1) {
      target += log(1 - h(j, mu_2, C, D));
    }
    target += log(h(out[i], mu_2, C, D));
  }
    
  for (i in 1:M) {
    for (j in 0:notout[i]-1) {
      target += log(1 - h(j, mu_2, C, D));
    }
  }
    
  //mu_2 ~ lognormal(25, 0.75);
  mu_2 ~ normal(30, 25);
  C ~ beta(1, 2);
  D ~ beta(1, 5);
}

generated quantities {
  real mu_1 = C * mu_2;
  real L = D * mu_2;
}

