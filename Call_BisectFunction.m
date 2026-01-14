% Code Required To Run The Bisection Method Function

f = @(x) x^2 - 2;  %replace with your desired function

% Define variables
lower = 0;          %replace with desired lower guess
upper = 2;          %replace with desired upper guess
tol = 1e-6;         %replace with desired tolerance

% Call the bisection function 
[root, errors] = Bisect_Method(f, lower, upper, tol);

% Display results 
fprintf('Root found: %f\n', root(end));
fprintf('Number of iterations: %d\n', length(errors));