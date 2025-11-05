function [x, ft] = EProjSimplex_new(v, k)
% EProjSimplex_new: Projects a vector onto the L1 simplex with sum constraint
%
% Problem:
%   minimize  1/2 ||x - v||^2
%   subject to x >= 0, sum(x) = k
%
% Inputs:
%   v - Input vector to be projected
%   k - Sum constraint for the simplex (default: 1 if not specified)
%
% Outputs:
%   x - Projection of v onto the simplex
%   ft - Number of iterations taken for convergence

% Set default value for k if not provided
if nargin < 2
    k = 1;
end

ft = 1;  % Initialize iteration counter
n = length(v);  % Dimensionality of the input vector v

% Preprocess the input vector to initialize the projection candidate
v0 = v - mean(v) + k / n;

% Check if all elements of the preprocessed vector are non-negative
vmin = min(v0);
if vmin < 0
    % If negative elements exist, perform iterative projection
    f = 1;  % Initial residual value
    lambda_m = 0;  % Initial Lagrange multiplier guess
    
    % Iterate until convergence (residual below threshold)
    while abs(f) > 1e-10
        % Update candidate vector by subtracting the Lagrange multiplier
        v1 = v0 - lambda_m;
        
        % Identify positive elements (potential non-zero components of the projection)
        posidx = v1 > 0;
        npos = sum(posidx);  % Count of positive elements
        
        % Gradient of the residual function
        g = -npos;
        % Residual (difference between sum of positive elements and k)
        f = sum(v1(posidx)) - k;
        
        % Update Lagrange multiplier using gradient descent
        lambda_m = lambda_m - f / g;
        
        ft = ft + 1;  % Increment iteration counter
        
        % Prevent infinite loops by enforcing maximum iterations
        if ft > 100
            x = max(v1, 0);  % Truncate to non-negative values
            break;
        end
    end
    
    % Final projection: ensure non-negativity
    x = max(v1, 0);
else
    % If all preprocessed elements are non-negative, it's already on the simplex
    x = v0;
end
end