function [root, errors] = Bisect_Method(func, lower_guess, upper_guess, tol)
    % Initial setup
    err = 1; 
    n = 1; 
    n_max = 1000; 

    % Pre-allocate arrays 
    root = zeros(1, n_max); 
    errors = zeros(1, n_max); 

    % Check if a root exists between bounds
    test = func(lower_guess) * func(upper_guess);
    if test > 0
        error('No sign change detected. Provide better guesses.');
    end

    % Initialize first guess
    root(n) = upper_guess;
    errors(n) = err;

    % Bisection loop
    while n < n_max && err > tol
        root_new = (upper_guess + lower_guess)/2;

        test = func(lower_guess) * func(root_new);
        if test < 0
            upper_guess = root_new;
        elseif test > 0
            lower_guess = root_new;
        else
            fprintf('Exact root found!\n');
            break;
        end

        % Relative error 
        err = abs((root_new - root(n))/root_new); 

        % Update iteration info
        n = n + 1;
        root(n) = root_new;
        errors(n) = err;
    end

    
    root = root(1:n);    
    errors = errors(1:n); 
end
