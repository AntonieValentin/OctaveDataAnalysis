% Computes the probability density function of the multivariate gaussian distribution.
function probabilities = multivariate_gaussian(X, mean_values, variances)
    for i = 1 : size(X, 1)
      probabilities(i, :) = gaussian_distribution(X(i, :), mean_values, variances);
      #pentru fiecare element X(i,:) calculez probalitatea de aparitie printre valorile din dataset, apeland functia gaussian_distribution
    end
endfunction
