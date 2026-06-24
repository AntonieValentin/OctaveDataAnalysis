function [P] = get_lower_inverse (L)
  # TO DO: Determinati printr-o metoda matriceala neiterativa inversa
  # unei matrici de tipul lower
  n = size(L, 1);
  In = eye(n);
  X = horzcat(L, In);
  for i = 1 : n
    for j = 1 : (i-1)
      X(i, :) -= X(i, j) .* X(j, :);
    endfor
    X(i, :) = X(i, :) ./ X(i, i);
  endfor
  P = X(:, n + 1 : (2 .* n));
  % aflu inversa cu Gauss-Jordan, pentru o matrice inferior triunghiulara
endfunction
