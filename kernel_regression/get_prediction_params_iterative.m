function [a] = get_prediction_params_iterative (K, y, lambda)
  # TO DO: folosind metode iterative, implementati logica
  # pentru a obtine vectorul coloana a, asa cum este descris in enuntul temei
  Im = eye(size(K, 1));
  X = lambda .* Im + K;
  x0 = zeros(size(K, 1),size(K, 1));
  % gasesc inversa printr-o metdoda iterativa, metoda gradientului conjugat5
  % numarul de interatii este 10, iar tol este o valoare f f mica: 0.00000001
  inversaA = conjugate_gradient(X, Im, x0, 0.00000001,10);
  a = lambda .* inversaA * y;
endfunction
