function probability = gaussian_distribution(X, mean_value, variance)
    n = size(mean_value, 2);
    numitor = sqrt((2 * pi) ^ n .* det(variance));
    probability = exp(-0.5 .* (X - mean_value) * inv(variance) * (X - mean_value)') ./ numitor;
    # calculez probabilitatea de aparitie al unui element X printre valorile din dataset
endfunction
