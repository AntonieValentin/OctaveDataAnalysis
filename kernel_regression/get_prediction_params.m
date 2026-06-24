function [a] = get_prediction_params (K, y, lambda)
  # TO DO: folosind metode neiterative, implementati logica
  # aplic formula din pdf pentru a obtine vectorul coloana a, asa cum este descris in enuntul temei
  Im = eye(size(K,1));
  X = get_lower_inverse(cholesky(lambda .* Im + K));
  Y = X' * X;
  a = lambda .* Y * y;
endfunction
