% This function estimates the parameters of a Gaussian distribution using the data in X.
function [mean_values variances] = estimate_gaussian(X)
    for i = 1 : size(X,2)
      mean_values(:, i) = sum(X(:, i)) / size(X, 1);
    end
    #fac media pe coloane
    sum = zeros(size(X, 2));
    for i = 1 : size(X, 1)
      sum = sum + (X(i, :) - mean_values)' * (X(i, :) - mean_values);
    end
    variances = sum ./ size(X,1);
    #calculez varianta folosind formula din pdf
endfunction
